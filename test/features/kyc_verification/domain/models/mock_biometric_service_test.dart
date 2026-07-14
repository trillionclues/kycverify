import 'package:flutter_test/flutter_test.dart';
import 'package:kycverify/features/kyc_verification/data/services/mock_biometric_service.dart';
import 'package:kycverify/features/kyc_verification/domain/errors/kyc_api_error.dart';

void main() {
  group("MockBiometricServiceTests", () {
    test("returns a passing confidence score when failure rate is zero", () async {
      final service = MockBiometricService(
          failureRate: 0,
          minimumDelay: Duration.zero,
          randomDelaySeconds: 1
      );
      final result = await service.verifyMatch(
        capturedImageRef: "ref",
        referencePhotoUrl: "url",
      );
      result.when(
          ok: (score) => expect(score, greaterThanOrEqualTo(0.85)),
          err: (_) => fail("Expected a passing confidence score")
      );
    });

    test("returns an error when failure rate is one", () async {
      final service = MockBiometricService(
          failureRate: 1,
          minimumDelay: Duration.zero,
          randomDelaySeconds: 1
      );

      final result = await service.verifyMatch(
        capturedImageRef: "ref",
        referencePhotoUrl: "url",
      );

      result.when(
          ok: (_) => fail("Expected a low-confidence error"),
          err: (error) => expect(error, isA<LowConfidenceScore>())
      );
    });
  });}