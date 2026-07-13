// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verification_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VerificationEvent {

 VerificationStatus get status; DateTime get occurredAt;
/// Create a copy of VerificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerificationEventCopyWith<VerificationEvent> get copyWith => _$VerificationEventCopyWithImpl<VerificationEvent>(this as VerificationEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerificationEvent&&(identical(other.status, status) || other.status == status)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt));
}


@override
int get hashCode => Object.hash(runtimeType,status,occurredAt);

@override
String toString() {
  return 'VerificationEvent(status: $status, occurredAt: $occurredAt)';
}


}

/// @nodoc
abstract mixin class $VerificationEventCopyWith<$Res>  {
  factory $VerificationEventCopyWith(VerificationEvent value, $Res Function(VerificationEvent) _then) = _$VerificationEventCopyWithImpl;
@useResult
$Res call({
 VerificationStatus status, DateTime occurredAt
});


$VerificationStatusCopyWith<$Res> get status;

}
/// @nodoc
class _$VerificationEventCopyWithImpl<$Res>
    implements $VerificationEventCopyWith<$Res> {
  _$VerificationEventCopyWithImpl(this._self, this._then);

  final VerificationEvent _self;
  final $Res Function(VerificationEvent) _then;

/// Create a copy of VerificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? occurredAt = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VerificationStatus,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of VerificationEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VerificationStatusCopyWith<$Res> get status {
  
  return $VerificationStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [VerificationEvent].
extension VerificationEventPatterns on VerificationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerificationEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerificationEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerificationEvent value)  $default,){
final _that = this;
switch (_that) {
case _VerificationEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerificationEvent value)?  $default,){
final _that = this;
switch (_that) {
case _VerificationEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VerificationStatus status,  DateTime occurredAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerificationEvent() when $default != null:
return $default(_that.status,_that.occurredAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VerificationStatus status,  DateTime occurredAt)  $default,) {final _that = this;
switch (_that) {
case _VerificationEvent():
return $default(_that.status,_that.occurredAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VerificationStatus status,  DateTime occurredAt)?  $default,) {final _that = this;
switch (_that) {
case _VerificationEvent() when $default != null:
return $default(_that.status,_that.occurredAt);case _:
  return null;

}
}

}

/// @nodoc


class _VerificationEvent implements VerificationEvent {
  const _VerificationEvent({required this.status, required this.occurredAt});
  

@override final  VerificationStatus status;
@override final  DateTime occurredAt;

/// Create a copy of VerificationEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerificationEventCopyWith<_VerificationEvent> get copyWith => __$VerificationEventCopyWithImpl<_VerificationEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerificationEvent&&(identical(other.status, status) || other.status == status)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt));
}


@override
int get hashCode => Object.hash(runtimeType,status,occurredAt);

@override
String toString() {
  return 'VerificationEvent(status: $status, occurredAt: $occurredAt)';
}


}

/// @nodoc
abstract mixin class _$VerificationEventCopyWith<$Res> implements $VerificationEventCopyWith<$Res> {
  factory _$VerificationEventCopyWith(_VerificationEvent value, $Res Function(_VerificationEvent) _then) = __$VerificationEventCopyWithImpl;
@override @useResult
$Res call({
 VerificationStatus status, DateTime occurredAt
});


@override $VerificationStatusCopyWith<$Res> get status;

}
/// @nodoc
class __$VerificationEventCopyWithImpl<$Res>
    implements _$VerificationEventCopyWith<$Res> {
  __$VerificationEventCopyWithImpl(this._self, this._then);

  final _VerificationEvent _self;
  final $Res Function(_VerificationEvent) _then;

/// Create a copy of VerificationEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? occurredAt = null,}) {
  return _then(_VerificationEvent(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VerificationStatus,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of VerificationEvent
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
