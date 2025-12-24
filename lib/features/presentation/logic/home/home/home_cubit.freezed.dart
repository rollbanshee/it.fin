// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeState {

 UserModel get user; bool get loading; bool get logoutLoading; bool get deleteProfileLoading; bool get logOut; AppException? get error;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&(identical(other.user, user) || other.user == user)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.logoutLoading, logoutLoading) || other.logoutLoading == logoutLoading)&&(identical(other.deleteProfileLoading, deleteProfileLoading) || other.deleteProfileLoading == deleteProfileLoading)&&(identical(other.logOut, logOut) || other.logOut == logOut)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,user,loading,logoutLoading,deleteProfileLoading,logOut,error);

@override
String toString() {
  return 'HomeState(user: $user, loading: $loading, logoutLoading: $logoutLoading, deleteProfileLoading: $deleteProfileLoading, logOut: $logOut, error: $error)';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 UserModel user, bool loading, bool logoutLoading, bool deleteProfileLoading, bool logOut, AppException? error
});


$UserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? loading = null,Object? logoutLoading = null,Object? deleteProfileLoading = null,Object? logOut = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,logoutLoading: null == logoutLoading ? _self.logoutLoading : logoutLoading // ignore: cast_nullable_to_non_nullable
as bool,deleteProfileLoading: null == deleteProfileLoading ? _self.deleteProfileLoading : deleteProfileLoading // ignore: cast_nullable_to_non_nullable
as bool,logOut: null == logOut ? _self.logOut : logOut // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AppException?,
  ));
}
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserModel user,  bool loading,  bool logoutLoading,  bool deleteProfileLoading,  bool logOut,  AppException? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.user,_that.loading,_that.logoutLoading,_that.deleteProfileLoading,_that.logOut,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserModel user,  bool loading,  bool logoutLoading,  bool deleteProfileLoading,  bool logOut,  AppException? error)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.user,_that.loading,_that.logoutLoading,_that.deleteProfileLoading,_that.logOut,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserModel user,  bool loading,  bool logoutLoading,  bool deleteProfileLoading,  bool logOut,  AppException? error)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.user,_that.loading,_that.logoutLoading,_that.deleteProfileLoading,_that.logOut,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState implements HomeState {
  const _HomeState({this.user = const UserModel(), this.loading = false, this.logoutLoading = false, this.deleteProfileLoading = false, this.logOut = false, this.error});
  

@override@JsonKey() final  UserModel user;
@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool logoutLoading;
@override@JsonKey() final  bool deleteProfileLoading;
@override@JsonKey() final  bool logOut;
@override final  AppException? error;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&(identical(other.user, user) || other.user == user)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.logoutLoading, logoutLoading) || other.logoutLoading == logoutLoading)&&(identical(other.deleteProfileLoading, deleteProfileLoading) || other.deleteProfileLoading == deleteProfileLoading)&&(identical(other.logOut, logOut) || other.logOut == logOut)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,user,loading,logoutLoading,deleteProfileLoading,logOut,error);

@override
String toString() {
  return 'HomeState(user: $user, loading: $loading, logoutLoading: $logoutLoading, deleteProfileLoading: $deleteProfileLoading, logOut: $logOut, error: $error)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 UserModel user, bool loading, bool logoutLoading, bool deleteProfileLoading, bool logOut, AppException? error
});


@override $UserModelCopyWith<$Res> get user;

}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? loading = null,Object? logoutLoading = null,Object? deleteProfileLoading = null,Object? logOut = null,Object? error = freezed,}) {
  return _then(_HomeState(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,logoutLoading: null == logoutLoading ? _self.logoutLoading : logoutLoading // ignore: cast_nullable_to_non_nullable
as bool,deleteProfileLoading: null == deleteProfileLoading ? _self.deleteProfileLoading : deleteProfileLoading // ignore: cast_nullable_to_non_nullable
as bool,logOut: null == logOut ? _self.logOut : logOut // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AppException?,
  ));
}

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
