import 'package:kycverify/features/kyc_verification/domain/models/verification_status.dart';

extension VerificationStatusProgress on VerificationStatus {
  int get stepIndex => switch (this) {
    Submitted() => 1,
    QueryingCentralDb() => 2,
    IdentityRetrieved() => 3,
    WatchlistScreening() => 4,
    BiometricVerification() => 5,
    RiskAssessment() => 6,
    Approved() || Rejected() => 6,
  };

  static const totalSteps = 6;
}
