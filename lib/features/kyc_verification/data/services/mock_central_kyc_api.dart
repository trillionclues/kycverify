import 'dart:math';

import 'package:kycverify/core/utils/result.dart';
import 'package:kycverify/features/kyc_verification/domain/errors/kyc_api_error.dart';
import 'package:kycverify/features/kyc_verification/domain/models/user_identity.dart';

class MockCentralKycApi {
  final double failureRate;
  final Duration minimumDelay;
  final int randomDelaySeconds;

  MockCentralKycApi({
    this.failureRate = 0.05,
    this.minimumDelay = const Duration(seconds: 3),
    this.randomDelaySeconds = 3,
}) : assert(failureRate >= 0 && failureRate <= 1),
     assert(randomDelaySeconds > 0);

  Future<Result<UserIdentity, IdentityNotFound>> queryIdentity(String idNumber) async {
    final random = Random();

    await Future.delayed(
      minimumDelay + Duration(seconds: random.nextInt(randomDelaySeconds))
    );

    if(random.nextDouble() < failureRate) {
      return Result.err(IdentityNotFound());
    }

    return Result.ok(
      UserIdentity(
        fullName: "Adaeze Okafor",
        dateOfBirth: DateTime(1994, 8, 14),
        address: "14 Admiralty Way, Lekki, Lagos",
        photoUrl: "https://example.com/placeholder-profile.jpg",
        idNumber: idNumber,
      )
    );

  }
}