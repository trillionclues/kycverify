// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_identity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserIdentity {

 String get fullName; DateTime get dateOfBirth; String get address; String get photoUrl; String get idNumber;
/// Create a copy of UserIdentity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserIdentityCopyWith<UserIdentity> get copyWith => _$UserIdentityCopyWithImpl<UserIdentity>(this as UserIdentity, _$identity);

  /// Serializes this UserIdentity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserIdentity&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth)&&(identical(other.address, address) || other.address == address)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.idNumber, idNumber) || other.idNumber == idNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fullName,dateOfBirth,address,photoUrl,idNumber);

@override
String toString() {
  return 'UserIdentity(fullName: $fullName, dateOfBirth: $dateOfBirth, address: $address, photoUrl: $photoUrl, idNumber: $idNumber)';
}


}

/// @nodoc
abstract mixin class $UserIdentityCopyWith<$Res>  {
  factory $UserIdentityCopyWith(UserIdentity value, $Res Function(UserIdentity) _then) = _$UserIdentityCopyWithImpl;
@useResult
$Res call({
 String fullName, DateTime dateOfBirth, String address, String photoUrl, String idNumber
});




}
/// @nodoc
class _$UserIdentityCopyWithImpl<$Res>
    implements $UserIdentityCopyWith<$Res> {
  _$UserIdentityCopyWithImpl(this._self, this._then);

  final UserIdentity _self;
  final $Res Function(UserIdentity) _then;

/// Create a copy of UserIdentity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fullName = null,Object? dateOfBirth = null,Object? address = null,Object? photoUrl = null,Object? idNumber = null,}) {
  return _then(_self.copyWith(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,dateOfBirth: null == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as DateTime,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,photoUrl: null == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String,idNumber: null == idNumber ? _self.idNumber : idNumber // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserIdentity].
extension UserIdentityPatterns on UserIdentity {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserIdentity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserIdentity() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserIdentity value)  $default,){
final _that = this;
switch (_that) {
case _UserIdentity():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserIdentity value)?  $default,){
final _that = this;
switch (_that) {
case _UserIdentity() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fullName,  DateTime dateOfBirth,  String address,  String photoUrl,  String idNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserIdentity() when $default != null:
return $default(_that.fullName,_that.dateOfBirth,_that.address,_that.photoUrl,_that.idNumber);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fullName,  DateTime dateOfBirth,  String address,  String photoUrl,  String idNumber)  $default,) {final _that = this;
switch (_that) {
case _UserIdentity():
return $default(_that.fullName,_that.dateOfBirth,_that.address,_that.photoUrl,_that.idNumber);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fullName,  DateTime dateOfBirth,  String address,  String photoUrl,  String idNumber)?  $default,) {final _that = this;
switch (_that) {
case _UserIdentity() when $default != null:
return $default(_that.fullName,_that.dateOfBirth,_that.address,_that.photoUrl,_that.idNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserIdentity implements UserIdentity {
  const _UserIdentity({required this.fullName, required this.dateOfBirth, required this.address, required this.photoUrl, required this.idNumber});
  factory _UserIdentity.fromJson(Map<String, dynamic> json) => _$UserIdentityFromJson(json);

@override final  String fullName;
@override final  DateTime dateOfBirth;
@override final  String address;
@override final  String photoUrl;
@override final  String idNumber;

/// Create a copy of UserIdentity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserIdentityCopyWith<_UserIdentity> get copyWith => __$UserIdentityCopyWithImpl<_UserIdentity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserIdentityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserIdentity&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth)&&(identical(other.address, address) || other.address == address)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.idNumber, idNumber) || other.idNumber == idNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fullName,dateOfBirth,address,photoUrl,idNumber);

@override
String toString() {
  return 'UserIdentity(fullName: $fullName, dateOfBirth: $dateOfBirth, address: $address, photoUrl: $photoUrl, idNumber: $idNumber)';
}


}

/// @nodoc
abstract mixin class _$UserIdentityCopyWith<$Res> implements $UserIdentityCopyWith<$Res> {
  factory _$UserIdentityCopyWith(_UserIdentity value, $Res Function(_UserIdentity) _then) = __$UserIdentityCopyWithImpl;
@override @useResult
$Res call({
 String fullName, DateTime dateOfBirth, String address, String photoUrl, String idNumber
});




}
/// @nodoc
class __$UserIdentityCopyWithImpl<$Res>
    implements _$UserIdentityCopyWith<$Res> {
  __$UserIdentityCopyWithImpl(this._self, this._then);

  final _UserIdentity _self;
  final $Res Function(_UserIdentity) _then;

/// Create a copy of UserIdentity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fullName = null,Object? dateOfBirth = null,Object? address = null,Object? photoUrl = null,Object? idNumber = null,}) {
  return _then(_UserIdentity(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,dateOfBirth: null == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as DateTime,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,photoUrl: null == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String,idNumber: null == idNumber ? _self.idNumber : idNumber // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
