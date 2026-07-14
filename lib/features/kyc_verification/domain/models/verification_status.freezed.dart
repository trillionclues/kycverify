// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verification_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VerificationStatus {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerificationStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VerificationStatus()';
}


}

/// @nodoc
class $VerificationStatusCopyWith<$Res>  {
$VerificationStatusCopyWith(VerificationStatus _, $Res Function(VerificationStatus) __);
}


/// Adds pattern-matching-related methods to [VerificationStatus].
extension VerificationStatusPatterns on VerificationStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Submitted value)?  submitted,TResult Function( QueryingCentralDb value)?  queryingCentralDb,TResult Function( IdentityRetrieved value)?  identityRetrieved,TResult Function( WatchlistScreening value)?  watchlistScreening,TResult Function( BiometricVerification value)?  biometricVerification,TResult Function( RiskAssessment value)?  riskAssessment,TResult Function( Approved value)?  approved,TResult Function( Rejected value)?  rejected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Submitted() when submitted != null:
return submitted(_that);case QueryingCentralDb() when queryingCentralDb != null:
return queryingCentralDb(_that);case IdentityRetrieved() when identityRetrieved != null:
return identityRetrieved(_that);case WatchlistScreening() when watchlistScreening != null:
return watchlistScreening(_that);case BiometricVerification() when biometricVerification != null:
return biometricVerification(_that);case RiskAssessment() when riskAssessment != null:
return riskAssessment(_that);case Approved() when approved != null:
return approved(_that);case Rejected() when rejected != null:
return rejected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Submitted value)  submitted,required TResult Function( QueryingCentralDb value)  queryingCentralDb,required TResult Function( IdentityRetrieved value)  identityRetrieved,required TResult Function( WatchlistScreening value)  watchlistScreening,required TResult Function( BiometricVerification value)  biometricVerification,required TResult Function( RiskAssessment value)  riskAssessment,required TResult Function( Approved value)  approved,required TResult Function( Rejected value)  rejected,}){
final _that = this;
switch (_that) {
case Submitted():
return submitted(_that);case QueryingCentralDb():
return queryingCentralDb(_that);case IdentityRetrieved():
return identityRetrieved(_that);case WatchlistScreening():
return watchlistScreening(_that);case BiometricVerification():
return biometricVerification(_that);case RiskAssessment():
return riskAssessment(_that);case Approved():
return approved(_that);case Rejected():
return rejected(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Submitted value)?  submitted,TResult? Function( QueryingCentralDb value)?  queryingCentralDb,TResult? Function( IdentityRetrieved value)?  identityRetrieved,TResult? Function( WatchlistScreening value)?  watchlistScreening,TResult? Function( BiometricVerification value)?  biometricVerification,TResult? Function( RiskAssessment value)?  riskAssessment,TResult? Function( Approved value)?  approved,TResult? Function( Rejected value)?  rejected,}){
final _that = this;
switch (_that) {
case Submitted() when submitted != null:
return submitted(_that);case QueryingCentralDb() when queryingCentralDb != null:
return queryingCentralDb(_that);case IdentityRetrieved() when identityRetrieved != null:
return identityRetrieved(_that);case WatchlistScreening() when watchlistScreening != null:
return watchlistScreening(_that);case BiometricVerification() when biometricVerification != null:
return biometricVerification(_that);case RiskAssessment() when riskAssessment != null:
return riskAssessment(_that);case Approved() when approved != null:
return approved(_that);case Rejected() when rejected != null:
return rejected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String idNumber,  String idType,  DateTime timestamp)?  submitted,TResult Function( String idNumber,  int estimatedSeconds)?  queryingCentralDb,TResult Function( UserIdentity userIdentity)?  identityRetrieved,TResult Function( int checksCompleted,  int totalChecks)?  watchlistScreening,TResult Function( BiometricType biometricType,  double matchConfidence)?  biometricVerification,TResult Function( double riskScore,  List<RiskFactor> riskFactors)?  riskAssessment,TResult Function( String verificationId,  DateTime approvedAt,  Tier tier)?  approved,TResult Function( String reason,  DateTime rejectedAt,  bool canRetry)?  rejected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Submitted() when submitted != null:
return submitted(_that.idNumber,_that.idType,_that.timestamp);case QueryingCentralDb() when queryingCentralDb != null:
return queryingCentralDb(_that.idNumber,_that.estimatedSeconds);case IdentityRetrieved() when identityRetrieved != null:
return identityRetrieved(_that.userIdentity);case WatchlistScreening() when watchlistScreening != null:
return watchlistScreening(_that.checksCompleted,_that.totalChecks);case BiometricVerification() when biometricVerification != null:
return biometricVerification(_that.biometricType,_that.matchConfidence);case RiskAssessment() when riskAssessment != null:
return riskAssessment(_that.riskScore,_that.riskFactors);case Approved() when approved != null:
return approved(_that.verificationId,_that.approvedAt,_that.tier);case Rejected() when rejected != null:
return rejected(_that.reason,_that.rejectedAt,_that.canRetry);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String idNumber,  String idType,  DateTime timestamp)  submitted,required TResult Function( String idNumber,  int estimatedSeconds)  queryingCentralDb,required TResult Function( UserIdentity userIdentity)  identityRetrieved,required TResult Function( int checksCompleted,  int totalChecks)  watchlistScreening,required TResult Function( BiometricType biometricType,  double matchConfidence)  biometricVerification,required TResult Function( double riskScore,  List<RiskFactor> riskFactors)  riskAssessment,required TResult Function( String verificationId,  DateTime approvedAt,  Tier tier)  approved,required TResult Function( String reason,  DateTime rejectedAt,  bool canRetry)  rejected,}) {final _that = this;
switch (_that) {
case Submitted():
return submitted(_that.idNumber,_that.idType,_that.timestamp);case QueryingCentralDb():
return queryingCentralDb(_that.idNumber,_that.estimatedSeconds);case IdentityRetrieved():
return identityRetrieved(_that.userIdentity);case WatchlistScreening():
return watchlistScreening(_that.checksCompleted,_that.totalChecks);case BiometricVerification():
return biometricVerification(_that.biometricType,_that.matchConfidence);case RiskAssessment():
return riskAssessment(_that.riskScore,_that.riskFactors);case Approved():
return approved(_that.verificationId,_that.approvedAt,_that.tier);case Rejected():
return rejected(_that.reason,_that.rejectedAt,_that.canRetry);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String idNumber,  String idType,  DateTime timestamp)?  submitted,TResult? Function( String idNumber,  int estimatedSeconds)?  queryingCentralDb,TResult? Function( UserIdentity userIdentity)?  identityRetrieved,TResult? Function( int checksCompleted,  int totalChecks)?  watchlistScreening,TResult? Function( BiometricType biometricType,  double matchConfidence)?  biometricVerification,TResult? Function( double riskScore,  List<RiskFactor> riskFactors)?  riskAssessment,TResult? Function( String verificationId,  DateTime approvedAt,  Tier tier)?  approved,TResult? Function( String reason,  DateTime rejectedAt,  bool canRetry)?  rejected,}) {final _that = this;
switch (_that) {
case Submitted() when submitted != null:
return submitted(_that.idNumber,_that.idType,_that.timestamp);case QueryingCentralDb() when queryingCentralDb != null:
return queryingCentralDb(_that.idNumber,_that.estimatedSeconds);case IdentityRetrieved() when identityRetrieved != null:
return identityRetrieved(_that.userIdentity);case WatchlistScreening() when watchlistScreening != null:
return watchlistScreening(_that.checksCompleted,_that.totalChecks);case BiometricVerification() when biometricVerification != null:
return biometricVerification(_that.biometricType,_that.matchConfidence);case RiskAssessment() when riskAssessment != null:
return riskAssessment(_that.riskScore,_that.riskFactors);case Approved() when approved != null:
return approved(_that.verificationId,_that.approvedAt,_that.tier);case Rejected() when rejected != null:
return rejected(_that.reason,_that.rejectedAt,_that.canRetry);case _:
  return null;

}
}

}

/// @nodoc


class Submitted implements VerificationStatus {
  const Submitted({required this.idNumber, required this.idType, required this.timestamp});
  

 final  String idNumber;
 final  String idType;
 final  DateTime timestamp;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmittedCopyWith<Submitted> get copyWith => _$SubmittedCopyWithImpl<Submitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Submitted&&(identical(other.idNumber, idNumber) || other.idNumber == idNumber)&&(identical(other.idType, idType) || other.idType == idType)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode => Object.hash(runtimeType,idNumber,idType,timestamp);

@override
String toString() {
  return 'VerificationStatus.submitted(idNumber: $idNumber, idType: $idType, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $SubmittedCopyWith<$Res> implements $VerificationStatusCopyWith<$Res> {
  factory $SubmittedCopyWith(Submitted value, $Res Function(Submitted) _then) = _$SubmittedCopyWithImpl;
@useResult
$Res call({
 String idNumber, String idType, DateTime timestamp
});




}
/// @nodoc
class _$SubmittedCopyWithImpl<$Res>
    implements $SubmittedCopyWith<$Res> {
  _$SubmittedCopyWithImpl(this._self, this._then);

  final Submitted _self;
  final $Res Function(Submitted) _then;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? idNumber = null,Object? idType = null,Object? timestamp = null,}) {
  return _then(Submitted(
idNumber: null == idNumber ? _self.idNumber : idNumber // ignore: cast_nullable_to_non_nullable
as String,idType: null == idType ? _self.idType : idType // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class QueryingCentralDb implements VerificationStatus {
  const QueryingCentralDb({required this.idNumber, required this.estimatedSeconds});
  

 final  String idNumber;
 final  int estimatedSeconds;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QueryingCentralDbCopyWith<QueryingCentralDb> get copyWith => _$QueryingCentralDbCopyWithImpl<QueryingCentralDb>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QueryingCentralDb&&(identical(other.idNumber, idNumber) || other.idNumber == idNumber)&&(identical(other.estimatedSeconds, estimatedSeconds) || other.estimatedSeconds == estimatedSeconds));
}


@override
int get hashCode => Object.hash(runtimeType,idNumber,estimatedSeconds);

@override
String toString() {
  return 'VerificationStatus.queryingCentralDb(idNumber: $idNumber, estimatedSeconds: $estimatedSeconds)';
}


}

/// @nodoc
abstract mixin class $QueryingCentralDbCopyWith<$Res> implements $VerificationStatusCopyWith<$Res> {
  factory $QueryingCentralDbCopyWith(QueryingCentralDb value, $Res Function(QueryingCentralDb) _then) = _$QueryingCentralDbCopyWithImpl;
@useResult
$Res call({
 String idNumber, int estimatedSeconds
});




}
/// @nodoc
class _$QueryingCentralDbCopyWithImpl<$Res>
    implements $QueryingCentralDbCopyWith<$Res> {
  _$QueryingCentralDbCopyWithImpl(this._self, this._then);

  final QueryingCentralDb _self;
  final $Res Function(QueryingCentralDb) _then;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? idNumber = null,Object? estimatedSeconds = null,}) {
  return _then(QueryingCentralDb(
idNumber: null == idNumber ? _self.idNumber : idNumber // ignore: cast_nullable_to_non_nullable
as String,estimatedSeconds: null == estimatedSeconds ? _self.estimatedSeconds : estimatedSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class IdentityRetrieved implements VerificationStatus {
  const IdentityRetrieved({required this.userIdentity});
  

 final  UserIdentity userIdentity;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IdentityRetrievedCopyWith<IdentityRetrieved> get copyWith => _$IdentityRetrievedCopyWithImpl<IdentityRetrieved>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IdentityRetrieved&&(identical(other.userIdentity, userIdentity) || other.userIdentity == userIdentity));
}


@override
int get hashCode => Object.hash(runtimeType,userIdentity);

@override
String toString() {
  return 'VerificationStatus.identityRetrieved(userIdentity: $userIdentity)';
}


}

/// @nodoc
abstract mixin class $IdentityRetrievedCopyWith<$Res> implements $VerificationStatusCopyWith<$Res> {
  factory $IdentityRetrievedCopyWith(IdentityRetrieved value, $Res Function(IdentityRetrieved) _then) = _$IdentityRetrievedCopyWithImpl;
@useResult
$Res call({
 UserIdentity userIdentity
});


$UserIdentityCopyWith<$Res> get userIdentity;

}
/// @nodoc
class _$IdentityRetrievedCopyWithImpl<$Res>
    implements $IdentityRetrievedCopyWith<$Res> {
  _$IdentityRetrievedCopyWithImpl(this._self, this._then);

  final IdentityRetrieved _self;
  final $Res Function(IdentityRetrieved) _then;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userIdentity = null,}) {
  return _then(IdentityRetrieved(
userIdentity: null == userIdentity ? _self.userIdentity : userIdentity // ignore: cast_nullable_to_non_nullable
as UserIdentity,
  ));
}

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserIdentityCopyWith<$Res> get userIdentity {
  
  return $UserIdentityCopyWith<$Res>(_self.userIdentity, (value) {
    return _then(_self.copyWith(userIdentity: value));
  });
}
}

/// @nodoc


class WatchlistScreening implements VerificationStatus {
  const WatchlistScreening({required this.checksCompleted, required this.totalChecks});
  

 final  int checksCompleted;
 final  int totalChecks;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistScreeningCopyWith<WatchlistScreening> get copyWith => _$WatchlistScreeningCopyWithImpl<WatchlistScreening>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistScreening&&(identical(other.checksCompleted, checksCompleted) || other.checksCompleted == checksCompleted)&&(identical(other.totalChecks, totalChecks) || other.totalChecks == totalChecks));
}


@override
int get hashCode => Object.hash(runtimeType,checksCompleted,totalChecks);

@override
String toString() {
  return 'VerificationStatus.watchlistScreening(checksCompleted: $checksCompleted, totalChecks: $totalChecks)';
}


}

/// @nodoc
abstract mixin class $WatchlistScreeningCopyWith<$Res> implements $VerificationStatusCopyWith<$Res> {
  factory $WatchlistScreeningCopyWith(WatchlistScreening value, $Res Function(WatchlistScreening) _then) = _$WatchlistScreeningCopyWithImpl;
@useResult
$Res call({
 int checksCompleted, int totalChecks
});




}
/// @nodoc
class _$WatchlistScreeningCopyWithImpl<$Res>
    implements $WatchlistScreeningCopyWith<$Res> {
  _$WatchlistScreeningCopyWithImpl(this._self, this._then);

  final WatchlistScreening _self;
  final $Res Function(WatchlistScreening) _then;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? checksCompleted = null,Object? totalChecks = null,}) {
  return _then(WatchlistScreening(
checksCompleted: null == checksCompleted ? _self.checksCompleted : checksCompleted // ignore: cast_nullable_to_non_nullable
as int,totalChecks: null == totalChecks ? _self.totalChecks : totalChecks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BiometricVerification implements VerificationStatus {
  const BiometricVerification({required this.biometricType, required this.matchConfidence});
  

 final  BiometricType biometricType;
 final  double matchConfidence;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BiometricVerificationCopyWith<BiometricVerification> get copyWith => _$BiometricVerificationCopyWithImpl<BiometricVerification>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BiometricVerification&&(identical(other.biometricType, biometricType) || other.biometricType == biometricType)&&(identical(other.matchConfidence, matchConfidence) || other.matchConfidence == matchConfidence));
}


@override
int get hashCode => Object.hash(runtimeType,biometricType,matchConfidence);

@override
String toString() {
  return 'VerificationStatus.biometricVerification(biometricType: $biometricType, matchConfidence: $matchConfidence)';
}


}

/// @nodoc
abstract mixin class $BiometricVerificationCopyWith<$Res> implements $VerificationStatusCopyWith<$Res> {
  factory $BiometricVerificationCopyWith(BiometricVerification value, $Res Function(BiometricVerification) _then) = _$BiometricVerificationCopyWithImpl;
@useResult
$Res call({
 BiometricType biometricType, double matchConfidence
});




}
/// @nodoc
class _$BiometricVerificationCopyWithImpl<$Res>
    implements $BiometricVerificationCopyWith<$Res> {
  _$BiometricVerificationCopyWithImpl(this._self, this._then);

  final BiometricVerification _self;
  final $Res Function(BiometricVerification) _then;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? biometricType = null,Object? matchConfidence = null,}) {
  return _then(BiometricVerification(
biometricType: null == biometricType ? _self.biometricType : biometricType // ignore: cast_nullable_to_non_nullable
as BiometricType,matchConfidence: null == matchConfidence ? _self.matchConfidence : matchConfidence // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class RiskAssessment implements VerificationStatus {
  const RiskAssessment({required this.riskScore, required final  List<RiskFactor> riskFactors}): _riskFactors = riskFactors;
  

 final  double riskScore;
 final  List<RiskFactor> _riskFactors;
 List<RiskFactor> get riskFactors {
  if (_riskFactors is EqualUnmodifiableListView) return _riskFactors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_riskFactors);
}


/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RiskAssessmentCopyWith<RiskAssessment> get copyWith => _$RiskAssessmentCopyWithImpl<RiskAssessment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RiskAssessment&&(identical(other.riskScore, riskScore) || other.riskScore == riskScore)&&const DeepCollectionEquality().equals(other._riskFactors, _riskFactors));
}


@override
int get hashCode => Object.hash(runtimeType,riskScore,const DeepCollectionEquality().hash(_riskFactors));

@override
String toString() {
  return 'VerificationStatus.riskAssessment(riskScore: $riskScore, riskFactors: $riskFactors)';
}


}

/// @nodoc
abstract mixin class $RiskAssessmentCopyWith<$Res> implements $VerificationStatusCopyWith<$Res> {
  factory $RiskAssessmentCopyWith(RiskAssessment value, $Res Function(RiskAssessment) _then) = _$RiskAssessmentCopyWithImpl;
@useResult
$Res call({
 double riskScore, List<RiskFactor> riskFactors
});




}
/// @nodoc
class _$RiskAssessmentCopyWithImpl<$Res>
    implements $RiskAssessmentCopyWith<$Res> {
  _$RiskAssessmentCopyWithImpl(this._self, this._then);

  final RiskAssessment _self;
  final $Res Function(RiskAssessment) _then;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? riskScore = null,Object? riskFactors = null,}) {
  return _then(RiskAssessment(
riskScore: null == riskScore ? _self.riskScore : riskScore // ignore: cast_nullable_to_non_nullable
as double,riskFactors: null == riskFactors ? _self._riskFactors : riskFactors // ignore: cast_nullable_to_non_nullable
as List<RiskFactor>,
  ));
}


}

/// @nodoc


class Approved implements VerificationStatus {
  const Approved({required this.verificationId, required this.approvedAt, required this.tier});
  

 final  String verificationId;
 final  DateTime approvedAt;
 final  Tier tier;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApprovedCopyWith<Approved> get copyWith => _$ApprovedCopyWithImpl<Approved>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Approved&&(identical(other.verificationId, verificationId) || other.verificationId == verificationId)&&(identical(other.approvedAt, approvedAt) || other.approvedAt == approvedAt)&&(identical(other.tier, tier) || other.tier == tier));
}


@override
int get hashCode => Object.hash(runtimeType,verificationId,approvedAt,tier);

@override
String toString() {
  return 'VerificationStatus.approved(verificationId: $verificationId, approvedAt: $approvedAt, tier: $tier)';
}


}

/// @nodoc
abstract mixin class $ApprovedCopyWith<$Res> implements $VerificationStatusCopyWith<$Res> {
  factory $ApprovedCopyWith(Approved value, $Res Function(Approved) _then) = _$ApprovedCopyWithImpl;
@useResult
$Res call({
 String verificationId, DateTime approvedAt, Tier tier
});




}
/// @nodoc
class _$ApprovedCopyWithImpl<$Res>
    implements $ApprovedCopyWith<$Res> {
  _$ApprovedCopyWithImpl(this._self, this._then);

  final Approved _self;
  final $Res Function(Approved) _then;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? verificationId = null,Object? approvedAt = null,Object? tier = null,}) {
  return _then(Approved(
verificationId: null == verificationId ? _self.verificationId : verificationId // ignore: cast_nullable_to_non_nullable
as String,approvedAt: null == approvedAt ? _self.approvedAt : approvedAt // ignore: cast_nullable_to_non_nullable
as DateTime,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as Tier,
  ));
}


}

/// @nodoc


class Rejected implements VerificationStatus {
  const Rejected({required this.reason, required this.rejectedAt, required this.canRetry});
  

 final  String reason;
 final  DateTime rejectedAt;
 final  bool canRetry;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RejectedCopyWith<Rejected> get copyWith => _$RejectedCopyWithImpl<Rejected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Rejected&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.rejectedAt, rejectedAt) || other.rejectedAt == rejectedAt)&&(identical(other.canRetry, canRetry) || other.canRetry == canRetry));
}


@override
int get hashCode => Object.hash(runtimeType,reason,rejectedAt,canRetry);

@override
String toString() {
  return 'VerificationStatus.rejected(reason: $reason, rejectedAt: $rejectedAt, canRetry: $canRetry)';
}


}

/// @nodoc
abstract mixin class $RejectedCopyWith<$Res> implements $VerificationStatusCopyWith<$Res> {
  factory $RejectedCopyWith(Rejected value, $Res Function(Rejected) _then) = _$RejectedCopyWithImpl;
@useResult
$Res call({
 String reason, DateTime rejectedAt, bool canRetry
});




}
/// @nodoc
class _$RejectedCopyWithImpl<$Res>
    implements $RejectedCopyWith<$Res> {
  _$RejectedCopyWithImpl(this._self, this._then);

  final Rejected _self;
  final $Res Function(Rejected) _then;

/// Create a copy of VerificationStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,Object? rejectedAt = null,Object? canRetry = null,}) {
  return _then(Rejected(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,rejectedAt: null == rejectedAt ? _self.rejectedAt : rejectedAt // ignore: cast_nullable_to_non_nullable
as DateTime,canRetry: null == canRetry ? _self.canRetry : canRetry // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
