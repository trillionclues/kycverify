import 'package:flutter_test/flutter_test.dart';
import 'package:kycverify/core/constants/kyc_enums.dart';
import 'package:kycverify/features/kyc_verification/domain/models/kyc_session.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status.dart';

void main() {
  group('KycSession', () {
    test('isTerminal is false while in progress', () {
      final session = KycSession(
        sessionId: 's1',
        userName: 'Excel',
        status: const VerificationStatus.queryingCentralDb(
            idNumber: '1', estimatedSeconds: 3),
        createdAt: DateTime.now(),
      );

      expect(session.isTerminal, isFalse);
      expect(session.isApproved, isNull);
    });

    test('isTerminal is true and isApproved true when approved', () {
      final session = KycSession(
        sessionId: 's1',
        userName: 'Excel',
        status: VerificationStatus.approved(
          verificationId: 'v1',
          approvedAt: DateTime.now(),
          tier: Tier.basic,
        ),
        createdAt: DateTime.now(),
      );

      expect(session.isTerminal, isTrue);
      expect(session.isApproved, isTrue);
    });

    test('isTerminal is true and isApproved false when rejected', () {
      final session = KycSession(
        sessionId: 's1',
        userName: 'Excel',
        status: VerificationStatus.rejected(
          reason: 'no match',
          rejectedAt: DateTime.now(),
          canRetry: true,
        ),
        createdAt: DateTime.now(),
      );

      expect(session.isTerminal, isTrue);
      expect(session.isApproved, isFalse);
    });
  });
}