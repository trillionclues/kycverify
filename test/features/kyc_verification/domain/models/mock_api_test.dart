import 'package:flutter_test/flutter_test.dart';
import 'package:kycverify/features/kyc_verification/data/services/mock_central_kyc_api.dart';
import 'package:kycverify/features/kyc_verification/domain/errors/kyc_api_error.dart';

void main() {
  group("MockApiTests", () {
    test('returns an identity when failure rate is zero', () async {
      final api = MockCentralKycApi(
        failureRate: 0,
        minimumDelay: Duration.zero,
      );

      final result = await api.queryIdentity('12345678901');

      result.when(
        ok: (identity) => expect(identity.idNumber, '12345678901'),
        err: (_) => fail('Expected an identity'),
      );
    });
    test("returns an error when failure rate is one", () async {
      final api = MockCentralKycApi(
        failureRate: 1,
        minimumDelay: Duration.zero
      );

      final result = await api.queryIdentity("12345678901");

      result.when(
        ok: (_) => fail('Expected an error'),
        err: (error) => expect(error, isA<IdentityNotFound>()),
      );
    });
  });
}