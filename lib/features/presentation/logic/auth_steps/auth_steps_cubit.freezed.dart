// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_steps_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthStepsState {

 int get currentPage; bool get loading; bool get resendLoading; String get phoneError; String get smsError; String get nameError; String? get dateError; String get error; AuthEffect? get effect;
/// Create a copy of AuthStepsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStepsStateCopyWith<AuthStepsState> get copyWith => _$AuthStepsStateCopyWithImpl<AuthStepsState>(this as AuthStepsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthStepsState&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.resendLoading, resendLoading) || other.resendLoading == resendLoading)&&(identical(other.phoneError, phoneError) || other.phoneError == phoneError)&&(identical(other.smsError, smsError) || other.smsError == smsError)&&(identical(other.nameError, nameError) || other.nameError == nameError)&&(identical(other.dateError, dateError) || other.dateError == dateError)&&(identical(other.error, error) || other.error == error)&&(identical(other.effect, effect) || other.effect == effect));
}


@override
int get hashCode => Object.hash(runtimeType,currentPage,loading,resendLoading,phoneError,smsError,nameError,dateError,error,effect);

@override
String toString() {
  return 'AuthStepsState(currentPage: $currentPage, loading: $loading, resendLoading: $resendLoading, phoneError: $phoneError, smsError: $smsError, nameError: $nameError, dateError: $dateError, error: $error, effect: $effect)';
}


}

/// @nodoc
abstract mixin class $AuthStepsStateCopyWith<$Res>  {
  factory $AuthStepsStateCopyWith(AuthStepsState value, $Res Function(AuthStepsState) _then) = _$AuthStepsStateCopyWithImpl;
@useResult
$Res call({
 int currentPage, bool loading, bool resendLoading, String phoneError, String smsError, String nameError, String? dateError, String error, AuthEffect? effect
});




}
/// @nodoc
class _$AuthStepsStateCopyWithImpl<$Res>
    implements $AuthStepsStateCopyWith<$Res> {
  _$AuthStepsStateCopyWithImpl(this._self, this._then);

  final AuthStepsState _self;
  final $Res Function(AuthStepsState) _then;

/// Create a copy of AuthStepsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPage = null,Object? loading = null,Object? resendLoading = null,Object? phoneError = null,Object? smsError = null,Object? nameError = null,Object? dateError = freezed,Object? error = null,Object? effect = freezed,}) {
  return _then(_self.copyWith(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,resendLoading: null == resendLoading ? _self.resendLoading : resendLoading // ignore: cast_nullable_to_non_nullable
as bool,phoneError: null == phoneError ? _self.phoneError : phoneError // ignore: cast_nullable_to_non_nullable
as String,smsError: null == smsError ? _self.smsError : smsError // ignore: cast_nullable_to_non_nullable
as String,nameError: null == nameError ? _self.nameError : nameError // ignore: cast_nullable_to_non_nullable
as String,dateError: freezed == dateError ? _self.dateError : dateError // ignore: cast_nullable_to_non_nullable
as String?,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,effect: freezed == effect ? _self.effect : effect // ignore: cast_nullable_to_non_nullable
as AuthEffect?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthStepsState].
extension AuthStepsStatePatterns on AuthStepsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthStepsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthStepsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthStepsState value)  $default,){
final _that = this;
switch (_that) {
case _AuthStepsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthStepsState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthStepsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int currentPage,  bool loading,  bool resendLoading,  String phoneError,  String smsError,  String nameError,  String? dateError,  String error,  AuthEffect? effect)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthStepsState() when $default != null:
return $default(_that.currentPage,_that.loading,_that.resendLoading,_that.phoneError,_that.smsError,_that.nameError,_that.dateError,_that.error,_that.effect);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int currentPage,  bool loading,  bool resendLoading,  String phoneError,  String smsError,  String nameError,  String? dateError,  String error,  AuthEffect? effect)  $default,) {final _that = this;
switch (_that) {
case _AuthStepsState():
return $default(_that.currentPage,_that.loading,_that.resendLoading,_that.phoneError,_that.smsError,_that.nameError,_that.dateError,_that.error,_that.effect);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int currentPage,  bool loading,  bool resendLoading,  String phoneError,  String smsError,  String nameError,  String? dateError,  String error,  AuthEffect? effect)?  $default,) {final _that = this;
switch (_that) {
case _AuthStepsState() when $default != null:
return $default(_that.currentPage,_that.loading,_that.resendLoading,_that.phoneError,_that.smsError,_that.nameError,_that.dateError,_that.error,_that.effect);case _:
  return null;

}
}

}

/// @nodoc


class _AuthStepsState implements AuthStepsState {
  const _AuthStepsState({this.currentPage = 0, this.loading = false, this.resendLoading = false, this.phoneError = '', this.smsError = '', this.nameError = '', this.dateError = null, this.error = '', this.effect});
  

@override@JsonKey() final  int currentPage;
@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool resendLoading;
@override@JsonKey() final  String phoneError;
@override@JsonKey() final  String smsError;
@override@JsonKey() final  String nameError;
@override@JsonKey() final  String? dateError;
@override@JsonKey() final  String error;
@override final  AuthEffect? effect;

/// Create a copy of AuthStepsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthStepsStateCopyWith<_AuthStepsState> get copyWith => __$AuthStepsStateCopyWithImpl<_AuthStepsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthStepsState&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.resendLoading, resendLoading) || other.resendLoading == resendLoading)&&(identical(other.phoneError, phoneError) || other.phoneError == phoneError)&&(identical(other.smsError, smsError) || other.smsError == smsError)&&(identical(other.nameError, nameError) || other.nameError == nameError)&&(identical(other.dateError, dateError) || other.dateError == dateError)&&(identical(other.error, error) || other.error == error)&&(identical(other.effect, effect) || other.effect == effect));
}


@override
int get hashCode => Object.hash(runtimeType,currentPage,loading,resendLoading,phoneError,smsError,nameError,dateError,error,effect);

@override
String toString() {
  return 'AuthStepsState(currentPage: $currentPage, loading: $loading, resendLoading: $resendLoading, phoneError: $phoneError, smsError: $smsError, nameError: $nameError, dateError: $dateError, error: $error, effect: $effect)';
}


}

/// @nodoc
abstract mixin class _$AuthStepsStateCopyWith<$Res> implements $AuthStepsStateCopyWith<$Res> {
  factory _$AuthStepsStateCopyWith(_AuthStepsState value, $Res Function(_AuthStepsState) _then) = __$AuthStepsStateCopyWithImpl;
@override @useResult
$Res call({
 int currentPage, bool loading, bool resendLoading, String phoneError, String smsError, String nameError, String? dateError, String error, AuthEffect? effect
});




}
/// @nodoc
class __$AuthStepsStateCopyWithImpl<$Res>
    implements _$AuthStepsStateCopyWith<$Res> {
  __$AuthStepsStateCopyWithImpl(this._self, this._then);

  final _AuthStepsState _self;
  final $Res Function(_AuthStepsState) _then;

/// Create a copy of AuthStepsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPage = null,Object? loading = null,Object? resendLoading = null,Object? phoneError = null,Object? smsError = null,Object? nameError = null,Object? dateError = freezed,Object? error = null,Object? effect = freezed,}) {
  return _then(_AuthStepsState(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,resendLoading: null == resendLoading ? _self.resendLoading : resendLoading // ignore: cast_nullable_to_non_nullable
as bool,phoneError: null == phoneError ? _self.phoneError : phoneError // ignore: cast_nullable_to_non_nullable
as String,smsError: null == smsError ? _self.smsError : smsError // ignore: cast_nullable_to_non_nullable
as String,nameError: null == nameError ? _self.nameError : nameError // ignore: cast_nullable_to_non_nullable
as String,dateError: freezed == dateError ? _self.dateError : dateError // ignore: cast_nullable_to_non_nullable
as String?,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,effect: freezed == effect ? _self.effect : effect // ignore: cast_nullable_to_non_nullable
as AuthEffect?,
  ));
}


}

// dart format on
