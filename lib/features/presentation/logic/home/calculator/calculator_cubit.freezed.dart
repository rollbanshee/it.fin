// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calculator_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CalculatorState {

 UserModel? get user; double get amount; double get term; int get refundAmount; DateTime? get deadline; bool get isLoading; String get error; CalcModel get calc;
/// Create a copy of CalculatorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalculatorStateCopyWith<CalculatorState> get copyWith => _$CalculatorStateCopyWithImpl<CalculatorState>(this as CalculatorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalculatorState&&(identical(other.user, user) || other.user == user)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.term, term) || other.term == term)&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error)&&(identical(other.calc, calc) || other.calc == calc));
}


@override
int get hashCode => Object.hash(runtimeType,user,amount,term,refundAmount,deadline,isLoading,error,calc);

@override
String toString() {
  return 'CalculatorState(user: $user, amount: $amount, term: $term, refundAmount: $refundAmount, deadline: $deadline, isLoading: $isLoading, error: $error, calc: $calc)';
}


}

/// @nodoc
abstract mixin class $CalculatorStateCopyWith<$Res>  {
  factory $CalculatorStateCopyWith(CalculatorState value, $Res Function(CalculatorState) _then) = _$CalculatorStateCopyWithImpl;
@useResult
$Res call({
 UserModel? user, double amount, double term, int refundAmount, DateTime? deadline, bool isLoading, String error, CalcModel calc
});


$UserModelCopyWith<$Res>? get user;$CalcModelCopyWith<$Res> get calc;

}
/// @nodoc
class _$CalculatorStateCopyWithImpl<$Res>
    implements $CalculatorStateCopyWith<$Res> {
  _$CalculatorStateCopyWithImpl(this._self, this._then);

  final CalculatorState _self;
  final $Res Function(CalculatorState) _then;

/// Create a copy of CalculatorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = freezed,Object? amount = null,Object? term = null,Object? refundAmount = null,Object? deadline = freezed,Object? isLoading = null,Object? error = null,Object? calc = null,}) {
  return _then(_self.copyWith(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,term: null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as double,refundAmount: null == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as int,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,calc: null == calc ? _self.calc : calc // ignore: cast_nullable_to_non_nullable
as CalcModel,
  ));
}
/// Create a copy of CalculatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of CalculatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalcModelCopyWith<$Res> get calc {
  
  return $CalcModelCopyWith<$Res>(_self.calc, (value) {
    return _then(_self.copyWith(calc: value));
  });
}
}


/// Adds pattern-matching-related methods to [CalculatorState].
extension CalculatorStatePatterns on CalculatorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalculatorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalculatorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalculatorState value)  $default,){
final _that = this;
switch (_that) {
case _CalculatorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalculatorState value)?  $default,){
final _that = this;
switch (_that) {
case _CalculatorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserModel? user,  double amount,  double term,  int refundAmount,  DateTime? deadline,  bool isLoading,  String error,  CalcModel calc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalculatorState() when $default != null:
return $default(_that.user,_that.amount,_that.term,_that.refundAmount,_that.deadline,_that.isLoading,_that.error,_that.calc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserModel? user,  double amount,  double term,  int refundAmount,  DateTime? deadline,  bool isLoading,  String error,  CalcModel calc)  $default,) {final _that = this;
switch (_that) {
case _CalculatorState():
return $default(_that.user,_that.amount,_that.term,_that.refundAmount,_that.deadline,_that.isLoading,_that.error,_that.calc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserModel? user,  double amount,  double term,  int refundAmount,  DateTime? deadline,  bool isLoading,  String error,  CalcModel calc)?  $default,) {final _that = this;
switch (_that) {
case _CalculatorState() when $default != null:
return $default(_that.user,_that.amount,_that.term,_that.refundAmount,_that.deadline,_that.isLoading,_that.error,_that.calc);case _:
  return null;

}
}

}

/// @nodoc


class _CalculatorState implements CalculatorState {
  const _CalculatorState({this.user, this.amount = 0, this.term = 0, this.refundAmount = 0, this.deadline, this.isLoading = false, this.error = '', this.calc = const CalcModel()});
  

@override final  UserModel? user;
@override@JsonKey() final  double amount;
@override@JsonKey() final  double term;
@override@JsonKey() final  int refundAmount;
@override final  DateTime? deadline;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  String error;
@override@JsonKey() final  CalcModel calc;

/// Create a copy of CalculatorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalculatorStateCopyWith<_CalculatorState> get copyWith => __$CalculatorStateCopyWithImpl<_CalculatorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalculatorState&&(identical(other.user, user) || other.user == user)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.term, term) || other.term == term)&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error)&&(identical(other.calc, calc) || other.calc == calc));
}


@override
int get hashCode => Object.hash(runtimeType,user,amount,term,refundAmount,deadline,isLoading,error,calc);

@override
String toString() {
  return 'CalculatorState(user: $user, amount: $amount, term: $term, refundAmount: $refundAmount, deadline: $deadline, isLoading: $isLoading, error: $error, calc: $calc)';
}


}

/// @nodoc
abstract mixin class _$CalculatorStateCopyWith<$Res> implements $CalculatorStateCopyWith<$Res> {
  factory _$CalculatorStateCopyWith(_CalculatorState value, $Res Function(_CalculatorState) _then) = __$CalculatorStateCopyWithImpl;
@override @useResult
$Res call({
 UserModel? user, double amount, double term, int refundAmount, DateTime? deadline, bool isLoading, String error, CalcModel calc
});


@override $UserModelCopyWith<$Res>? get user;@override $CalcModelCopyWith<$Res> get calc;

}
/// @nodoc
class __$CalculatorStateCopyWithImpl<$Res>
    implements _$CalculatorStateCopyWith<$Res> {
  __$CalculatorStateCopyWithImpl(this._self, this._then);

  final _CalculatorState _self;
  final $Res Function(_CalculatorState) _then;

/// Create a copy of CalculatorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = freezed,Object? amount = null,Object? term = null,Object? refundAmount = null,Object? deadline = freezed,Object? isLoading = null,Object? error = null,Object? calc = null,}) {
  return _then(_CalculatorState(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,term: null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as double,refundAmount: null == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as int,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,calc: null == calc ? _self.calc : calc // ignore: cast_nullable_to_non_nullable
as CalcModel,
  ));
}

/// Create a copy of CalculatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of CalculatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalcModelCopyWith<$Res> get calc {
  
  return $CalcModelCopyWith<$Res>(_self.calc, (value) {
    return _then(_self.copyWith(calc: value));
  });
}
}

// dart format on
