import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kycverify/core/constants/kyc_enums.dart';
import 'package:kycverify/features/kyc_verification/domain/models/user_identity.dart';

part 'verification_status.freezed.dart';
// part 'user_identity.dart';
// part 'kyc_enums.dart';

@freezed
sealed class VerificationStatus with _$VerificationStatus {
  const factory VerificationStatus.submitted({
    required String idNumber,
    required String idType,
    required DateTime timestamp,
  }) = Submitted;

  const factory VerificationStatus.queryingCentralDb({
    required String idNumber,
    required int estimatedSeconds,
  }) = QueryingCentralDb;

  const factory VerificationStatus.identityRetrieved({
    required UserIdentity userIdentity,
  }) = IdentityRetrieved;

  const factory VerificationStatus.watchlistScreening({
    required int checksCompleted,
    required int totalChecks,
  }) = WatchlistScreening;

  const factory VerificationStatus.biometricVerification({
    required BiometricType biometricType,
    required double matchConfidence,
  }) = BiometricVerification;

  const factory VerificationStatus.riskAssessment({
    required double riskScore,
    required List<RiskFactor> riskFactors,
  }) = RiskAssessment;

  const factory VerificationStatus.approved({
    required String verificationId,
    required DateTime approvedAt,
    required Tier tier,
  }) = Approved;

  const factory VerificationStatus.rejected({
    required String reason,
    required DateTime rejectedAt,
    required bool canRetry,
  }) = Rejected;
}
