import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_identity.freezed.dart';
part 'user_identity.g.dart';

@freezed
abstract class UserIdentity with _$UserIdentity {
  const factory UserIdentity({
    required String fullName,
    required DateTime dateOfBirth,
    required String address,
    required String photoUrl,
    required String idNumber,
  }) = _UserIdentity;

  factory UserIdentity.fromJson(Map<String, dynamic> json) =>
      _$UserIdentityFromJson(json);
}