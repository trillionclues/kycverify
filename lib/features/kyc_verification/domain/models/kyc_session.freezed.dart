// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kyc_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KycSession {

 String get sessionId; String get userName; VerificationStatus get status; DateTime get createdAt; List<VerificationEvent> get history;
/// Create a copy of KycSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KycSessionCopyWith<KycSession> get copyWith => _$KycSessionCopyWithImpl<KycSession>(this as KycSession, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KycSession&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.history, history));
}


@override
int get hashCode => Object.hash(runtimeType,sessionId,userName,status,createdAt,const DeepCollectionEquality().hash(history));

@override
String toString() {
  return 'KycSession(sessionId: $sessionId, userName: $userName, status: $status, createdAt: $createdAt, history: $history)';
}


}

/// @nodoc
abstract mixin class $KycSessionCopyWith<$Res>  {
  factory $KycSessionCopyWith(KycSession value, $Res Function(KycSession) _then) = _$KycSessionCopyWithImpl;
@useResult
$Res call({
 String sessionId, String userName, VerificationStatus status, DateTime createdAt, List<VerificationEvent> history
});


$VerificationStatusCopyWith<$Res> get status;

}
/// @nodoc
class _$KycSessionCopyWithImpl<$Res>
    implements $KycSessionCopyWith<$Res> {
  _$KycSessionCopyWithImpl(this._self, this._then);

  final KycSession _self;
  final $Res Function(KycSession) _then;

/// Create a copy of KycSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? userName = null,Object? status = null,Object? createdAt = null,Object? history = null,}) {
  return _then(_self.copyWith(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VerificationStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<VerificationEvent>,
  ));
}
/// Create a copy of KycSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerificationStatusCopyWith<$Res> get status {
  
  return $VerificationStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [KycSession].
extension KycSessionPatterns on KycSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KycSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KycSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KycSession value)  $default,){
final _that = this;
switch (_that) {
case _KycSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KycSession value)?  $default,){
final _that = this;
switch (_that) {
case _KycSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  String userName,  VerificationStatus status,  DateTime createdAt,  List<VerificationEvent> history)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KycSession() when $default != null:
return $default(_that.sessionId,_that.userName,_that.status,_that.createdAt,_that.history);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  String userName,  VerificationStatus status,  DateTime createdAt,  List<VerificationEvent> history)  $default,) {final _that = this;
switch (_that) {
case _KycSession():
return $default(_that.sessionId,_that.userName,_that.status,_that.createdAt,_that.history);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  String userName,  VerificationStatus status,  DateTime createdAt,  List<VerificationEvent> history)?  $default,) {final _that = this;
switch (_that) {
case _KycSession() when $default != null:
return $default(_that.sessionId,_that.userName,_that.status,_that.createdAt,_that.history);case _:
  return null;

}
}

}

/// @nodoc


class _KycSession extends KycSession {
  const _KycSession({required this.sessionId, required this.userName, required this.status, required this.createdAt, final  List<VerificationEvent> history = const []}): _history = history,super._();
  

@override final  String sessionId;
@override final  String userName;
@override final  VerificationStatus status;
@override final  DateTime createdAt;
 final  List<VerificationEvent> _history;
@override@JsonKey() List<VerificationEvent> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}


/// Create a copy of KycSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KycSessionCopyWith<_KycSession> get copyWith => __$KycSessionCopyWithImpl<_KycSession>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KycSession&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._history, _history));
}


@override
int get hashCode => Object.hash(runtimeType,sessionId,userName,status,createdAt,const DeepCollectionEquality().hash(_history));

@override
String toString() {
  return 'KycSession(sessionId: $sessionId, userName: $userName, status: $status, createdAt: $createdAt, history: $history)';
}


}

/// @nodoc
abstract mixin class _$KycSessionCopyWith<$Res> implements $KycSessionCopyWith<$Res> {
  factory _$KycSessionCopyWith(_KycSession value, $Res Function(_KycSession) _then) = __$KycSessionCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, String userName, VerificationStatus status, DateTime createdAt, List<VerificationEvent> history
});


@override $VerificationStatusCopyWith<$Res> get status;

}
/// @nodoc
class __$KycSessionCopyWithImpl<$Res>
    implements _$KycSessionCopyWith<$Res> {
  __$KycSessionCopyWithImpl(this._self, this._then);

  final _KycSession _self;
  final $Res Function(_KycSession) _then;

/// Create a copy of KycSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? userName = null,Object? status = null,Object? createdAt = null,Object? history = null,}) {
  return _then(_KycSession(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VerificationStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<VerificationEvent>,
  ));
}

/// Create a copy of KycSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerificationStatusCopyWith<$Res> get status {
  
  return $VerificationStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

// dart format on
