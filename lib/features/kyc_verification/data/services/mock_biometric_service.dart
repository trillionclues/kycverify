import 'dart:math';

import 'package:kycverify/core/utils/result.dart';
import 'package:kycverify/features/kyc_verification/domain/errors/kyc_api_error.dart';

class MockBiometricService {
  final double confidenceThreshold;
  final double failureRate;
  final Duration minimumDelay;
  final int randomDelaySeconds;

  MockBiometricService({
    this.confidenceThreshold = 0.85,
    this.failureRate = 0.05,
    this.minimumDelay = const Duration(seconds: 2),
    this.randomDelaySeconds = 2,
}): assert(confidenceThreshold >= 0 && confidenceThreshold <= 1),
assert(failureRate >= 0 && failureRate <= 1),
assert(randomDelaySeconds > 0);

  Future<Result<double, LowConfidenceScore>> verifyMatch({
    required String capturedImageRef,
    required String referencePhotoUrl,
}) async {
    final random = Random();

    await Future.delayed(
      minimumDelay + Duration(seconds: random.nextInt(randomDelaySeconds))
    );

    if(random.nextDouble() < failureRate) {
      final failingScore = random.nextDouble() * confidenceThreshold;
      return Result.err(LowConfidenceScore(failingScore));
    }

    final passingScore = confidenceThreshold + random.nextDouble() * (1.0 - confidenceThreshold);
    return Result.ok(passingScore);

  }
}