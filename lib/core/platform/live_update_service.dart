import 'dart:async';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:kycverify/features/kyc_verification/domain/models/kyc_session.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status_progress.dart';

enum LiveUpdateEventType { userTapped }

class LiveUpdateEvent {
  const LiveUpdateEvent({required this.type, this.sessionId});

  final LiveUpdateEventType type;
  final String? sessionId;
}

abstract class LiveUpdateService {
  Future<void> startVerification(KycSession session);
  Future<void> updateVerification(KycSession session);
  Future<void> endVerification(String sessionId, {required bool approved});
  Stream<LiveUpdateEvent> get events;
}

class MethodChannelLiveUpdateService implements LiveUpdateService {
  MethodChannelLiveUpdateService() {
    _channel.setMethodCallHandler(_handleMethodCall);
  }

  static const _channel = MethodChannel('com.example.kycverify/verification');
  final _eventController = StreamController<LiveUpdateEvent>.broadcast();

  @override
  Stream<LiveUpdateEvent> get events => _eventController.stream;

  @override
  Future<void> startVerification(KycSession session) async {
    if (!Platform.isIOS && !Platform.isAndroid) return;
    try {
      await _channel.invokeMethod('startVerification', _toPayload(session));
    } on PlatformException catch (_) {
      // Gracefully degrade if not supported
    }
  }

  @override
  Future<void> updateVerification(KycSession session) async {
    if (!Platform.isIOS && !Platform.isAndroid) return;
    try {
      await _channel.invokeMethod('updateVerification', _toPayload(session));
    } on PlatformException catch (_) {
      // Gracefully degrade
    }
  }

  @override
  Future<void> endVerification(
    String sessionId, {
    required bool approved,
  }) async {
    if (!Platform.isIOS && !Platform.isAndroid) return;
    try {
      await _channel.invokeMethod('endVerification', {
        'sessionId': sessionId,
        'approved': approved,
      });
    } on PlatformException catch (_) {
      // Gracefully degrade
    }
  }

  Future<void> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case 'onUserTapped':
        final sessionId = call.arguments as String?;
        _eventController.add(
          LiveUpdateEvent(
            type: LiveUpdateEventType.userTapped,
            sessionId: sessionId,
          ),
        );
        break;
    }
  }

  Map<String, dynamic> _toPayload(KycSession session) {
    return {
      'sessionId': session.sessionId,
      'userName': session.userName,
      'idType': session.status.map(
        submitted: (s) => s.idType,
        queryingCentralDb: (s) => '',
        identityRetrieved: (s) => '',
        watchlistScreening: (s) => '',
        biometricVerification: (s) => '',
        riskAssessment: (s) => '',
        approved: (s) => s.tier.name,
        rejected: (s) => '',
      ),
      'currentStep': session.status.map(
        submitted: (_) => 'submitted',
        queryingCentralDb: (_) => 'queryingCentralDb',
        identityRetrieved: (_) => 'identityRetrieved',
        watchlistScreening: (_) => 'watchlistScreening',
        biometricVerification: (_) => 'biometricVerification',
        riskAssessment: (_) => 'riskAssessment',
        approved: (_) => 'approved',
        rejected: (_) => 'rejected',
      ),
      'stepIndex': session.status.stepIndex,
      'totalSteps': 6,
      'isComplete': session.isTerminal,
      'isApproved': session.isApproved,
    };
  }
}
