import 'package:kycverify/features/kyc_verification/domain/models/kyc_session.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status_progress.dart';

String displayTitleFor(VerificationStatus status) => switch (status) {
  Submitted() => 'Verification started',
  QueryingCentralDb() => 'Checking your ID',
  IdentityRetrieved() => 'Confirm your identity',
  WatchlistScreening() => 'Running security checks',
  BiometricVerification() => 'Verifying your face',
  RiskAssessment() => 'Finalizing review',
  Approved() => 'Identity verified',
  Rejected(reason: 'identity_not_found') => 'Please resubmit your ID',
  Rejected(reason: 'identity_mismatch') => 'Identity confirmation failed',
  Rejected(reason: 'watchlist_hit') => 'Watchlist hit detected',
  Rejected(reason: 'low_confidence_score') => 'Face match confidence was too low',
  Rejected(reason: 'high_risk_score') => 'Risk score too high',
  Rejected() => 'Verification unsuccessful',
};

String displaySubtitleFor(VerificationStatus status) => switch (status) {
  Submitted() => 'Preparing the verification session',
  QueryingCentralDb() => 'Querying the central registry',
  IdentityRetrieved() => 'Review the retrieved identity details',
  WatchlistScreening(:final checksCompleted, :final totalChecks) =>
    'Completed $checksCompleted of $totalChecks security checks',
  BiometricVerification(:final matchConfidence) =>
    'Confidence ${(matchConfidence * 100).toStringAsFixed(0)}%',
  RiskAssessment(:final riskScore) =>
    'Risk score ${(riskScore * 100).toStringAsFixed(0)}%',
  Approved() => 'The verification pipeline finished successfully',
  Rejected(reason: 'identity_not_found') => 'No matching identity record was found',
  Rejected(reason: 'identity_mismatch') => 'The user rejected the retrieved identity',
  Rejected(reason: 'watchlist_hit') => 'A watchlist match stopped the flow',
  Rejected(reason: 'low_confidence_score') => 'The biometric score fell below the threshold',
  Rejected(reason: 'high_risk_score') => 'The risk score exceeded the allowed threshold',
  Rejected() => 'The verification was stopped before completion',
};

String displayProgressLabelFor(VerificationStatus status) =>
    '${status.stepIndex} / ${VerificationStatusProgress.totalSteps}';

String? displayBiometricConfidenceFor(KycSession session) {
  for (final event in session.history.reversed) {
    final status = event.status;
    if (status is BiometricVerification) {
      return 'Match confidence ${(status.matchConfidence * 100).toStringAsFixed(1)}%';
    }
  }
  return null;
}
