// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_data_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MyDataState {

 UserModel get user; bool get isSaveCardButtonEnabled; bool get saveCardLoading; AppException? get saveCardError;
/// Create a copy of MyDataState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyDataStateCopyWith<MyDataState> get copyWith => _$MyDataStateCopyWithImpl<MyDataState>(this as MyDataState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyDataState&&(identical(other.user, user) || other.user == user)&&(identical(other.isSaveCardButtonEnabled, isSaveCardButtonEnabled) || other.isSaveCardButtonEnabled == isSaveCardButtonEnabled)&&(identical(other.saveCardLoading, saveCardLoading) || other.saveCardLoading == saveCardLoading)&&(identical(other.saveCardError, saveCardError) || other.saveCardError == saveCardError));
}


@override
int get hashCode => Object.hash(runtimeType,user,isSaveCardButtonEnabled,saveCardLoading,saveCardError);

@override
String toString() {
  return 'MyDataState(user: $user, isSaveCardButtonEnabled: $isSaveCardButtonEnabled, saveCardLoading: $saveCardLoading, saveCardError: $saveCardError)';
}


}

/// @nodoc
abstract mixin class $MyDataStateCopyWith<$Res>  {
  factory $MyDataStateCopyWith(MyDataState value, $Res Function(MyDataState) _then) = _$MyDataStateCopyWithImpl;
@useResult
$Res call({
 UserModel user, bool isSaveCardButtonEnabled, bool saveCardLoading, AppException? saveCardError
});


$UserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$MyDataStateCopyWithImpl<$Res>
    implements $MyDataStateCopyWith<$Res> {
  _$MyDataStateCopyWithImpl(this._self, this._then);

  final MyDataState _self;
  final $Res Function(MyDataState) _then;

/// Create a copy of MyDataState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? isSaveCardButtonEnabled = null,Object? saveCardLoading = null,Object? saveCardError = freezed,}) {
  return _then(_self.copyWith(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,isSaveCardButtonEnabled: null == isSaveCardButtonEnabled ? _self.isSaveCardButtonEnabled : isSaveCardButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,saveCardLoading: null == saveCardLoading ? _self.saveCardLoading : saveCardLoading // ignore: cast_nullable_to_non_nullable
as bool,saveCardError: freezed == saveCardError ? _self.saveCardError : saveCardError // ignore: cast_nullable_to_non_nullable
as AppException?,
  ));
}
/// Create a copy of MyDataState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [MyDataState].
extension MyDataStatePatterns on MyDataState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyDataState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyDataState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyDataState value)  $default,){
final _that = this;
switch (_that) {
case _MyDataState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyDataState value)?  $default,){
final _that = this;
switch (_that) {
case _MyDataState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserModel user,  bool isSaveCardButtonEnabled,  bool saveCardLoading,  AppException? saveCardError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyDataState() when $default != null:
return $default(_that.user,_that.isSaveCardButtonEnabled,_that.saveCardLoading,_that.saveCardError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserModel user,  bool isSaveCardButtonEnabled,  bool saveCardLoading,  AppException? saveCardError)  $default,) {final _that = this;
switch (_that) {
case _MyDataState():
return $default(_that.user,_that.isSaveCardButtonEnabled,_that.saveCardLoading,_that.saveCardError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserModel user,  bool isSaveCardButtonEnabled,  bool saveCardLoading,  AppException? saveCardError)?  $default,) {final _that = this;
switch (_that) {
case _MyDataState() when $default != null:
return $default(_that.user,_that.isSaveCardButtonEnabled,_that.saveCardLoading,_that.saveCardError);case _:
  return null;

}
}

}

/// @nodoc


class _MyDataState implements MyDataState {
  const _MyDataState({required this.user, this.isSaveCardButtonEnabled = false, this.saveCardLoading = false, this.saveCardError});
  

@override final  UserModel user;
@override@JsonKey() final  bool isSaveCardButtonEnabled;
@override@JsonKey() final  bool saveCardLoading;
@override final  AppException? saveCardError;

/// Create a copy of MyDataState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyDataStateCopyWith<_MyDataState> get copyWith => __$MyDataStateCopyWithImpl<_MyDataState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyDataState&&(identical(other.user, user) || other.user == user)&&(identical(other.isSaveCardButtonEnabled, isSaveCardButtonEnabled) || other.isSaveCardButtonEnabled == isSaveCardButtonEnabled)&&(identical(other.saveCardLoading, saveCardLoading) || other.saveCardLoading == saveCardLoading)&&(identical(other.saveCardError, saveCardError) || other.saveCardError == saveCardError));
}


@override
int get hashCode => Object.hash(runtimeType,user,isSaveCardButtonEnabled,saveCardLoading,saveCardError);

@override
String toString() {
  return 'MyDataState(user: $user, isSaveCardButtonEnabled: $isSaveCardButtonEnabled, saveCardLoading: $saveCardLoading, saveCardError: $saveCardError)';
}


}

/// @nodoc
abstract mixin class _$MyDataStateCopyWith<$Res> implements $MyDataStateCopyWith<$Res> {
  factory _$MyDataStateCopyWith(_MyDataState value, $Res Function(_MyDataState) _then) = __$MyDataStateCopyWithImpl;
@override @useResult
$Res call({
 UserModel user, bool isSaveCardButtonEnabled, bool saveCardLoading, AppException? saveCardError
});


@override $UserModelCopyWith<$Res> get user;

}
/// @nodoc
class __$MyDataStateCopyWithImpl<$Res>
    implements _$MyDataStateCopyWith<$Res> {
  __$MyDataStateCopyWithImpl(this._self, this._then);

  final _MyDataState _self;
  final $Res Function(_MyDataState) _then;

/// Create a copy of MyDataState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? isSaveCardButtonEnabled = null,Object? saveCardLoading = null,Object? saveCardError = freezed,}) {
  return _then(_MyDataState(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,isSaveCardButtonEnabled: null == isSaveCardButtonEnabled ? _self.isSaveCardButtonEnabled : isSaveCardButtonEnabled // ignore: cast_nullable_to_non_nullable
as bool,saveCardLoading: null == saveCardLoading ? _self.saveCardLoading : saveCardLoading // ignore: cast_nullable_to_non_nullable
as bool,saveCardError: freezed == saveCardError ? _self.saveCardError : saveCardError // ignore: cast_nullable_to_non_nullable
as AppException?,
  ));
}

/// Create a copy of MyDataState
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
