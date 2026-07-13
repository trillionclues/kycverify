
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status.dart';

part 'verification_event.freezed.dart';

@freezed
abstract class VerificationEvent  with _$VerificationEvent {
  const factory VerificationEvent({
    required VerificationStatus status,
    required DateTime occurredAt,
}) = _VerificationEvent;
}