// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loan_terms_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoanTermsState {

 bool get accepted; bool get checkbox; bool get isLoading; String get error;
/// Create a copy of LoanTermsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoanTermsStateCopyWith<LoanTermsState> get copyWith => _$LoanTermsStateCopyWithImpl<LoanTermsState>(this as LoanTermsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoanTermsState&&(identical(other.accepted, accepted) || other.accepted == accepted)&&(identical(other.checkbox, checkbox) || other.checkbox == checkbox)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,accepted,checkbox,isLoading,error);

@override
String toString() {
  return 'LoanTermsState(accepted: $accepted, checkbox: $checkbox, isLoading: $isLoading, error: $error)';
}


}

/// @nodoc
abstract mixin class $LoanTermsStateCopyWith<$Res>  {
  factory $LoanTermsStateCopyWith(LoanTermsState value, $Res Function(LoanTermsState) _then) = _$LoanTermsStateCopyWithImpl;
@useResult
$Res call({
 bool accepted, bool checkbox, bool isLoading, String error
});




}
/// @nodoc
class _$LoanTermsStateCopyWithImpl<$Res>
    implements $LoanTermsStateCopyWith<$Res> {
  _$LoanTermsStateCopyWithImpl(this._self, this._then);

  final LoanTermsState _self;
  final $Res Function(LoanTermsState) _then;

/// Create a copy of LoanTermsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accepted = null,Object? checkbox = null,Object? isLoading = null,Object? error = null,}) {
  return _then(_self.copyWith(
accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as bool,checkbox: null == checkbox ? _self.checkbox : checkbox // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LoanTermsState].
extension LoanTermsStatePatterns on LoanTermsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoanTermsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoanTermsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoanTermsState value)  $default,){
final _that = this;
switch (_that) {
case _LoanTermsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoanTermsState value)?  $default,){
final _that = this;
switch (_that) {
case _LoanTermsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool accepted,  bool checkbox,  bool isLoading,  String error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoanTermsState() when $default != null:
return $default(_that.accepted,_that.checkbox,_that.isLoading,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool accepted,  bool checkbox,  bool isLoading,  String error)  $default,) {final _that = this;
switch (_that) {
case _LoanTermsState():
return $default(_that.accepted,_that.checkbox,_that.isLoading,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool accepted,  bool checkbox,  bool isLoading,  String error)?  $default,) {final _that = this;
switch (_that) {
case _LoanTermsState() when $default != null:
return $default(_that.accepted,_that.checkbox,_that.isLoading,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _LoanTermsState implements LoanTermsState {
  const _LoanTermsState({this.accepted = false, this.checkbox = false, this.isLoading = false, this.error = ''});
  

@override@JsonKey() final  bool accepted;
@override@JsonKey() final  bool checkbox;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  String error;

/// Create a copy of LoanTermsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoanTermsStateCopyWith<_LoanTermsState> get copyWith => __$LoanTermsStateCopyWithImpl<_LoanTermsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoanTermsState&&(identical(other.accepted, accepted) || other.accepted == accepted)&&(identical(other.checkbox, checkbox) || other.checkbox == checkbox)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,accepted,checkbox,isLoading,error);

@override
String toString() {
  return 'LoanTermsState(accepted: $accepted, checkbox: $checkbox, isLoading: $isLoading, error: $error)';
}


}

/// @nodoc
abstract mixin class _$LoanTermsStateCopyWith<$Res> implements $LoanTermsStateCopyWith<$Res> {
  factory _$LoanTermsStateCopyWith(_LoanTermsState value, $Res Function(_LoanTermsState) _then) = __$LoanTermsStateCopyWithImpl;
@override @useResult
$Res call({
 bool accepted, bool checkbox, bool isLoading, String error
});




}
/// @nodoc
class __$LoanTermsStateCopyWithImpl<$Res>
    implements _$LoanTermsStateCopyWith<$Res> {
  __$LoanTermsStateCopyWithImpl(this._self, this._then);

  final _LoanTermsState _self;
  final $Res Function(_LoanTermsState) _then;

/// Create a copy of LoanTermsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accepted = null,Object? checkbox = null,Object? isLoading = null,Object? error = null,}) {
  return _then(_LoanTermsState(
accepted: null == accepted ? _self.accepted : accepted // ignore: cast_nullable_to_non_nullable
as bool,checkbox: null == checkbox ? _self.checkbox : checkbox // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
