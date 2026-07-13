/*
  This ties the user input, current status and timestamp and
  repository stream emits it instead of VerificationStatus
 */

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_event.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status.dart';

part 'kyc_session.freezed.dart';

@freezed
abstract class KycSession with _$KycSession {
  const factory KycSession({
    required String sessionId,
    required String userName,
    required VerificationStatus status,
    required DateTime createdAt,
    @Default([]) List<VerificationEvent> history,
}) = _KycSession;

  // private constructor lets you add computed getters
  const KycSession._();

  bool get isTerminal =>
      status is Approved || status is Rejected;

  bool? get isApproved => switch (status) {
    Approved() => true,
    Rejected() => false,
    _ => null,
  };
}