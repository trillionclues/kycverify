import 'dart:async';

import 'package:kycverify/core/constants/kyc_enums.dart';
import 'package:kycverify/features/kyc_verification/data/services/mock_biometric_service.dart';
import 'package:kycverify/features/kyc_verification/data/services/mock_central_kyc_api.dart';
import 'package:kycverify/features/kyc_verification/data/services/mock_risk_scoring_service.dart';
import 'package:kycverify/features/kyc_verification/data/services/mock_watchlist_service.dart';
import 'package:kycverify/features/kyc_verification/domain/models/kyc_session.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_event.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status.dart';
import 'package:kycverify/features/kyc_verification/domain/repositories/kyc_verification_repository.dart';

class KycVerificationRepositoryImpl implements KycVerificationRepository {
  KycVerificationRepositoryImpl({
    MockCentralKycApi? centralKycApi,
    MockWatchlistService? watchlistService,
    MockBiometricService? biometricService,
    MockRiskScoringService? riskScoringService,
  }) : _centralKycApi = centralKycApi ?? MockCentralKycApi(),
       _watchlistService = watchlistService ?? MockWatchlistService(),
       _biometricService = biometricService ?? MockBiometricService(),
       _riskScoringService = riskScoringService ?? MockRiskScoringService();

  final MockCentralKycApi _centralKycApi;
  final MockWatchlistService _watchlistService;
  final MockBiometricService _biometricService;
  final MockRiskScoringService _riskScoringService;
  final Set<StreamController<KycSession>> _controllers = {};

  @override
  Stream<KycSession> startVerification({
    required String sessionId,
    required String idNumber,
    required String idType,
    required BiometricType biometricType,
    required String capturedImageRef,
    required String referencePhotoUrl,
  }) {
    late final StreamController<KycSession> controller;
    var hasStarted = false;

    controller = StreamController<KycSession>.broadcast(
      onListen: () {
        if (hasStarted) return;
        hasStarted = true;
        unawaited(
          _runVerification(
            controller: controller,
            sessionId: sessionId,
            idNumber: idNumber,
            idType: idType,
            biometricType: biometricType,
            capturedImageRef: capturedImageRef,
            referencePhotoUrl: referencePhotoUrl,
          ),
        );
      },
    );
    _controllers.add(controller);

    return controller.stream;
  }

  Future<void> _runVerification({
    required StreamController<KycSession> controller,
    required String sessionId,
    required String idNumber,
    required String idType,
    required BiometricType biometricType,
    required String capturedImageRef,
    required String referencePhotoUrl,
  }) async {
    var session = KycSession(
      sessionId: sessionId,
      userName: 'Pending verification',
      status: VerificationStatus.submitted(
        idNumber: idNumber,
        idType: idType,
        timestamp: DateTime.now(),
      ),
      createdAt: DateTime.now(),
    );

    void emitStatus(VerificationStatus status) {
      final event = VerificationEvent(
        status: status,
        occurredAt: DateTime.now(),
      );
      session = session.copyWith(
        status: status,
        history: [...session.history, event],
      );
      controller.add(session);
    }

    void reject({required String reason, required bool canRetry}) {
      emitStatus(
        VerificationStatus.rejected(
          reason: reason,
          rejectedAt: DateTime.now(),
          canRetry: canRetry,
        ),
      );
    }

    try {
      emitStatus(session.status);
      emitStatus(
        VerificationStatus.queryingCentralDb(
          idNumber: idNumber,
          estimatedSeconds:
              _centralKycApi.minimumDelay.inSeconds +
              _centralKycApi.randomDelaySeconds -
              1,
        ),
      );

      var centralQueryFailed = false;
      final identityResult = await _centralKycApi.queryIdentity(idNumber);
      identityResult.when(
        ok: (identity) {
          session = session.copyWith(userName: identity.fullName);
          emitStatus(
            VerificationStatus.identityRetrieved(userIdentity: identity),
          );
        },
        err: (_) {
          centralQueryFailed = true;
          reject(reason: 'identity_not_found', canRetry: true);
        },
      );
      if (centralQueryFailed) return;

      emitStatus(
        const VerificationStatus.watchlistScreening(
          checksCompleted: 0,
          totalChecks: 3,
        ),
      );
      var watchlistFailed = false;
      final watchlistResult = await _watchlistService.screen(
        onProgress: (completed, total) {
          emitStatus(
            VerificationStatus.watchlistScreening(
              checksCompleted: completed,
              totalChecks: total,
            ),
          );
        },
      );
      watchlistResult.when(
        ok: (_) {},
        err: (_) {
          watchlistFailed = true;
          reject(reason: 'watchlist_hit', canRetry: false);
        },
      );
      if (watchlistFailed) return;

      var biometricFailed = false;
      double? biometricConfidence;
      final biometricResult = await _biometricService.verifyMatch(
        capturedImageRef: capturedImageRef,
        referencePhotoUrl: referencePhotoUrl,
      );
      biometricResult.when(
        ok: (confidence) {
          biometricConfidence = confidence;
          emitStatus(
            VerificationStatus.biometricVerification(
              biometricType: biometricType,
              matchConfidence: confidence,
            ),
          );
        },
        err: (error) {
          biometricFailed = true;
          emitStatus(
            VerificationStatus.biometricVerification(
              biometricType: biometricType,
              matchConfidence: error.score,
            ),
          );
          reject(reason: 'low_confidence_score', canRetry: true);
        },
      );
      if (biometricFailed) return;

      biometricConfidence = biometricResult.when(
        ok: (confidence) => confidence,
        err: (_) => throw StateError('Unreachable biometric result'),
      );
      final riskAssessment = _riskScoringService.assess(
        biometricConfidence: biometricConfidence!,
      );
      emitStatus(
        VerificationStatus.riskAssessment(
          riskScore: riskAssessment.riskScore,
          riskFactors: riskAssessment.riskFactors,
        ),
      );

      if (riskAssessment.riskScore >= _riskScoringService.riskThreshold) {
        reject(reason: 'high_risk_score', canRetry: false);
        return;
      }

      emitStatus(
        VerificationStatus.approved(
          verificationId: sessionId,
          approvedAt: DateTime.now(),
          tier: Tier.basic,
        ),
      );
    } catch (_) {
      reject(reason: 'verification_unavailable', canRetry: true);
    } finally {
      await controller.close();
      _controllers.remove(controller);
    }
  }

  @override
  Future<void> dispose() async {
    final controllers = List<StreamController<KycSession>>.of(_controllers);
    _controllers.clear();
    await Future.wait(controllers.map((controller) => controller.close()));
  }
}
