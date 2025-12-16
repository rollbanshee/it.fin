// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_service_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserManageState {

 bool get logoutLoading;
/// Create a copy of AppServiceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppServiceStateCopyWith<UserManageState> get copyWith => _$AppServiceStateCopyWithImpl<UserManageState>(this as UserManageState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserManageState&&(identical(other.logoutLoading, logoutLoading) || other.logoutLoading == logoutLoading));
}


@override
int get hashCode => Object.hash(runtimeType,logoutLoading);

@override
String toString() {
  return 'AppServiceState(logoutLoading: $logoutLoading)';
}


}

/// @nodoc
abstract mixin class $AppServiceStateCopyWith<$Res>  {
  factory $AppServiceStateCopyWith(UserManageState value, $Res Function(UserManageState) _then) = _$AppServiceStateCopyWithImpl;
@useResult
$Res call({
 bool logoutLoading
});




}
/// @nodoc
class _$AppServiceStateCopyWithImpl<$Res>
    implements $AppServiceStateCopyWith<$Res> {
  _$AppServiceStateCopyWithImpl(this._self, this._then);

  final UserManageState _self;
  final $Res Function(UserManageState) _then;

/// Create a copy of AppServiceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? logoutLoading = null,}) {
  return _then(_self.copyWith(
logoutLoading: null == logoutLoading ? _self.logoutLoading : logoutLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UserManageState].
extension AppServiceStatePatterns on UserManageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserManageState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserManageState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserManageState value)  $default,){
final _that = this;
switch (_that) {
case _UserManageState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserManageState value)?  $default,){
final _that = this;
switch (_that) {
case _UserManageState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool logoutLoading)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserManageState() when $default != null:
return $default(_that.logoutLoading);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool logoutLoading)  $default,) {final _that = this;
switch (_that) {
case _UserManageState():
return $default(_that.logoutLoading);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool logoutLoading)?  $default,) {final _that = this;
switch (_that) {
case _UserManageState() when $default != null:
return $default(_that.logoutLoading);case _:
  return null;

}
}

}

/// @nodoc


class _UserManageState implements UserManageState {
  const _UserManageState({this.logoutLoading = false});
  

@override@JsonKey() final  bool logoutLoading;

/// Create a copy of AppServiceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppServiceStateCopyWith<_UserManageState> get copyWith => __$AppServiceStateCopyWithImpl<_UserManageState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserManageState&&(identical(other.logoutLoading, logoutLoading) || other.logoutLoading == logoutLoading));
}


@override
int get hashCode => Object.hash(runtimeType,logoutLoading);

@override
String toString() {
  return 'AppServiceState(logoutLoading: $logoutLoading)';
}


}

/// @nodoc
abstract mixin class _$AppServiceStateCopyWith<$Res> implements $AppServiceStateCopyWith<$Res> {
  factory _$AppServiceStateCopyWith(_UserManageState value, $Res Function(_UserManageState) _then) = __$AppServiceStateCopyWithImpl;
@override @useResult
$Res call({
 bool logoutLoading
});




}
/// @nodoc
class __$AppServiceStateCopyWithImpl<$Res>
    implements _$AppServiceStateCopyWith<$Res> {
  __$AppServiceStateCopyWithImpl(this._self, this._then);

  final _UserManageState _self;
  final $Res Function(_UserManageState) _then;

/// Create a copy of AppServiceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? logoutLoading = null,}) {
  return _then(_UserManageState(
logoutLoading: null == logoutLoading ? _self.logoutLoading : logoutLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
