import 'package:kycverify/core/constants/kyc_enums.dart';
import 'package:kycverify/features/kyc_verification/domain/models/kyc_session.dart';

abstract interface class KycVerificationRepository {
  Stream<KycSession> startVerification({
    required String sessionId,
    required String idNumber,
    required String idType,
    required BiometricType biometricType,
    required String capturedImageRef,
    required String referencePhotoUrl,
  });

  Future<void> dispose();
}
