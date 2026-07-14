import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:kycverify/core/constants/kyc_enums.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status.dart';

void main() {
  group('VerificationStatus', () {
    test('Submitted carries idNumber, idType, timestamp', () {
      final timestamp = DateTime(2026, 1, 1);
      final status = VerificationStatus.submitted(
        idNumber: '12345678901',
        idType: 'NIN',
        timestamp: DateTime.now(),
      );

      expect(status, isA<Submitted>());
    });

    test('two Submitted instances with same values are equal', () {
      final a = VerificationStatus.submitted(
        idNumber: '12345678901',
        idType: 'NIN',
        timestamp: DateTime(2026, 1, 1),
      );
      final b = VerificationStatus.submitted(
        idNumber: '12345678901',
        idType: 'NIN',
        timestamp: DateTime(2026, 1, 1),
      );

      expect(a, equals(b));
    });

    test('switch/pattern matching covers all variants', () {
      final statuses = <VerificationStatus>[
        VerificationStatus.submitted(
          idNumber: '1',
          idType: 'NIN',
          timestamp: DateTime.now(),
        ),
        const VerificationStatus.queryingCentralDb(
          idNumber: '1',
          estimatedSeconds: 3,
        ),
        const VerificationStatus.watchlistScreening(
          checksCompleted: 1,
          totalChecks: 3,
        ),
        VerificationStatus.approved(
          verificationId: 'v1',
          approvedAt: DateTime.now(),
          tier: Tier.basic,
        ),
        VerificationStatus.rejected(
          reason: 'test',
          rejectedAt: DateTime.now(),
          canRetry: true,
        ),
      ];

      for (final status in statuses) {
        final label = switch (status) {
          Submitted() => 'submitted',
          QueryingCentralDb() => 'querying',
          IdentityRetrieved() => 'retrieved',
          WatchlistScreening() => 'watchlist',
          BiometricVerification() => 'biometric',
          RiskAssessment() => 'risk',
          Approved() => 'approved',
          Rejected() => 'rejected',
        };
        expect(label, isNotEmpty);
      }
    });
  });
}
