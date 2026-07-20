import 'package:kycverify/core/constants/kyc_enums.dart';
import 'package:kycverify/features/kyc_verification/domain/models/user_identity.dart';

class KycVerificationFlowArgs {
  const KycVerificationFlowArgs({
    required this.sessionId,
    required this.idNumber,
    required this.idType,
    required this.biometricType,
    required this.previewIdentity,
    required this.capturedImageRef,
    required this.referencePhotoUrl,
  });

  final String sessionId;
  final String idNumber;
  final String idType;
  final BiometricType biometricType;
  final UserIdentity previewIdentity;
  final String capturedImageRef;
  final String referencePhotoUrl;

  factory KycVerificationFlowArgs.demo({
    required String idNumber,
    required String idType,
  }) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final seed = idNumber.trim();
    final suffix = seed.isEmpty
        ? '0000'
        : seed.length <= 4
        ? seed.padLeft(4, '0')
        : seed.substring(seed.length - 4);

    return KycVerificationFlowArgs(
      sessionId: 'demo-$timestamp',
      idNumber: seed,
      idType: idType,
      biometricType: BiometricType.face,
      previewIdentity: UserIdentity(
        fullName: _displayNameFor(idType, suffix),
        dateOfBirth: DateTime(1994, 8, 14),
        address: '14 Admiralty Way, Lekki, Lagos',
        photoUrl: 'https://example.com/placeholder-profile.jpg',
        idNumber: seed,
      ),
      capturedImageRef: 'captured-face-$timestamp',
      referencePhotoUrl: 'https://example.com/placeholder-profile.jpg',
    );
  }

  static String _displayNameFor(String idType, String suffix) {
    return switch (idType.toUpperCase()) {
      'BVN' => 'Amina Bello',
      'PASSPORT' => 'Daniel Okeke',
      _ => 'Adaeze Okafor',
    };
  }
}
