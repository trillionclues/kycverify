// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_identity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserIdentity _$UserIdentityFromJson(Map<String, dynamic> json) =>
    _UserIdentity(
      fullName: json['fullName'] as String,
      dateOfBirth: DateTime.parse(json['dateOfBirth'] as String),
      address: json['address'] as String,
      photoUrl: json['photoUrl'] as String,
      idNumber: json['idNumber'] as String,
    );

Map<String, dynamic> _$UserIdentityToJson(_UserIdentity instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'dateOfBirth': instance.dateOfBirth.toIso8601String(),
      'address': instance.address,
      'photoUrl': instance.photoUrl,
      'idNumber': instance.idNumber,
    };
