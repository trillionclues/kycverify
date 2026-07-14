import 'package:flutter_test/flutter_test.dart';
import 'package:kycverify/core/constants/kyc_enums.dart';
import 'package:kycverify/features/kyc_verification/data/repositories/kyc_verification_repository_impl.dart';
import 'package:kycverify/features/kyc_verification/data/services/mock_biometric_service.dart';
import 'package:kycverify/features/kyc_verification/data/services/mock_central_kyc_api.dart';
import 'package:kycverify/features/kyc_verification/data/services/mock_risk_scoring_service.dart';
import 'package:kycverify/features/kyc_verification/data/services/mock_watchlist_service.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status.dart';

void main() {
  test('emits the complete approved verification pipeline', () async {
    final repository = KycVerificationRepositoryImpl(
      centralKycApi: MockCentralKycApi(
        failureRate: 0,
        minimumDelay: Duration.zero,
        randomDelaySeconds: 1,
      ),
      watchlistService: MockWatchlistService(
        failureRate: 0,
        totalMinimumDelay: Duration.zero,
        randomDelaySeconds: 1,
      ),
      biometricService: MockBiometricService(
        failureRate: 0,
        minimumDelay: Duration.zero,
        randomDelaySeconds: 1,
      ),
      riskScoringService: MockRiskScoringService(approvalRate: 1),
    );

    final sessions = await repository
        .startVerification(
          sessionId: 'session-1',
          idNumber: '12345678901',
          idType: 'NIN',
          biometricType: BiometricType.face,
          capturedImageRef: 'captured-image',
          referencePhotoUrl: 'https://example.com/photo.jpg',
        )
        .toList();

    expect(sessions.first.status, isA<Submitted>());
    expect(
      sessions.where((session) => session.status is WatchlistScreening),
      isNotEmpty,
    );
    expect(sessions.last.status, isA<Approved>());
    expect(sessions.last.history.length, sessions.length);
  });
}
