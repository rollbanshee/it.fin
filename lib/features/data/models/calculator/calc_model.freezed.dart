// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calc_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CalcModel {

@JsonKey(name: 'min_sum') int get minSum;@JsonKey(name: 'max_sum') int get maxSum;@JsonKey(name: 'min_period') int get minPeriod;@JsonKey(name: 'max_period') int get maxPeriod;@JsonKey(name: 'psk') int get psk;
/// Create a copy of CalcModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalcModelCopyWith<CalcModel> get copyWith => _$CalcModelCopyWithImpl<CalcModel>(this as CalcModel, _$identity);

  /// Serializes this CalcModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalcModel&&(identical(other.minSum, minSum) || other.minSum == minSum)&&(identical(other.maxSum, maxSum) || other.maxSum == maxSum)&&(identical(other.minPeriod, minPeriod) || other.minPeriod == minPeriod)&&(identical(other.maxPeriod, maxPeriod) || other.maxPeriod == maxPeriod)&&(identical(other.psk, psk) || other.psk == psk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minSum,maxSum,minPeriod,maxPeriod,psk);

@override
String toString() {
  return 'CalcModel(minSum: $minSum, maxSum: $maxSum, minPeriod: $minPeriod, maxPeriod: $maxPeriod, psk: $psk)';
}


}

/// @nodoc
abstract mixin class $CalcModelCopyWith<$Res>  {
  factory $CalcModelCopyWith(CalcModel value, $Res Function(CalcModel) _then) = _$CalcModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'min_sum') int minSum,@JsonKey(name: 'max_sum') int maxSum,@JsonKey(name: 'min_period') int minPeriod,@JsonKey(name: 'max_period') int maxPeriod,@JsonKey(name: 'psk') int psk
});




}
/// @nodoc
class _$CalcModelCopyWithImpl<$Res>
    implements $CalcModelCopyWith<$Res> {
  _$CalcModelCopyWithImpl(this._self, this._then);

  final CalcModel _self;
  final $Res Function(CalcModel) _then;

/// Create a copy of CalcModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minSum = null,Object? maxSum = null,Object? minPeriod = null,Object? maxPeriod = null,Object? psk = null,}) {
  return _then(_self.copyWith(
minSum: null == minSum ? _self.minSum : minSum // ignore: cast_nullable_to_non_nullable
as int,maxSum: null == maxSum ? _self.maxSum : maxSum // ignore: cast_nullable_to_non_nullable
as int,minPeriod: null == minPeriod ? _self.minPeriod : minPeriod // ignore: cast_nullable_to_non_nullable
as int,maxPeriod: null == maxPeriod ? _self.maxPeriod : maxPeriod // ignore: cast_nullable_to_non_nullable
as int,psk: null == psk ? _self.psk : psk // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CalcModel].
extension CalcModelPatterns on CalcModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalcModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalcModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalcModel value)  $default,){
final _that = this;
switch (_that) {
case _CalcModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalcModel value)?  $default,){
final _that = this;
switch (_that) {
case _CalcModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'min_sum')  int minSum, @JsonKey(name: 'max_sum')  int maxSum, @JsonKey(name: 'min_period')  int minPeriod, @JsonKey(name: 'max_period')  int maxPeriod, @JsonKey(name: 'psk')  int psk)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalcModel() when $default != null:
return $default(_that.minSum,_that.maxSum,_that.minPeriod,_that.maxPeriod,_that.psk);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'min_sum')  int minSum, @JsonKey(name: 'max_sum')  int maxSum, @JsonKey(name: 'min_period')  int minPeriod, @JsonKey(name: 'max_period')  int maxPeriod, @JsonKey(name: 'psk')  int psk)  $default,) {final _that = this;
switch (_that) {
case _CalcModel():
return $default(_that.minSum,_that.maxSum,_that.minPeriod,_that.maxPeriod,_that.psk);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'min_sum')  int minSum, @JsonKey(name: 'max_sum')  int maxSum, @JsonKey(name: 'min_period')  int minPeriod, @JsonKey(name: 'max_period')  int maxPeriod, @JsonKey(name: 'psk')  int psk)?  $default,) {final _that = this;
switch (_that) {
case _CalcModel() when $default != null:
return $default(_that.minSum,_that.maxSum,_that.minPeriod,_that.maxPeriod,_that.psk);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalcModel implements CalcModel {
  const _CalcModel({@JsonKey(name: 'min_sum') this.minSum = 10000, @JsonKey(name: 'max_sum') this.maxSum = 100000, @JsonKey(name: 'min_period') this.minPeriod = 61, @JsonKey(name: 'max_period') this.maxPeriod = 365, @JsonKey(name: 'psk') this.psk = 24});
  factory _CalcModel.fromJson(Map<String, dynamic> json) => _$CalcModelFromJson(json);

@override@JsonKey(name: 'min_sum') final  int minSum;
@override@JsonKey(name: 'max_sum') final  int maxSum;
@override@JsonKey(name: 'min_period') final  int minPeriod;
@override@JsonKey(name: 'max_period') final  int maxPeriod;
@override@JsonKey(name: 'psk') final  int psk;

/// Create a copy of CalcModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalcModelCopyWith<_CalcModel> get copyWith => __$CalcModelCopyWithImpl<_CalcModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalcModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalcModel&&(identical(other.minSum, minSum) || other.minSum == minSum)&&(identical(other.maxSum, maxSum) || other.maxSum == maxSum)&&(identical(other.minPeriod, minPeriod) || other.minPeriod == minPeriod)&&(identical(other.maxPeriod, maxPeriod) || other.maxPeriod == maxPeriod)&&(identical(other.psk, psk) || other.psk == psk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minSum,maxSum,minPeriod,maxPeriod,psk);

@override
String toString() {
  return 'CalcModel(minSum: $minSum, maxSum: $maxSum, minPeriod: $minPeriod, maxPeriod: $maxPeriod, psk: $psk)';
}


}

/// @nodoc
abstract mixin class _$CalcModelCopyWith<$Res> implements $CalcModelCopyWith<$Res> {
  factory _$CalcModelCopyWith(_CalcModel value, $Res Function(_CalcModel) _then) = __$CalcModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'min_sum') int minSum,@JsonKey(name: 'max_sum') int maxSum,@JsonKey(name: 'min_period') int minPeriod,@JsonKey(name: 'max_period') int maxPeriod,@JsonKey(name: 'psk') int psk
});




}
/// @nodoc
class __$CalcModelCopyWithImpl<$Res>
    implements _$CalcModelCopyWith<$Res> {
  __$CalcModelCopyWithImpl(this._self, this._then);

  final _CalcModel _self;
  final $Res Function(_CalcModel) _then;

/// Create a copy of CalcModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minSum = null,Object? maxSum = null,Object? minPeriod = null,Object? maxPeriod = null,Object? psk = null,}) {
  return _then(_CalcModel(
minSum: null == minSum ? _self.minSum : minSum // ignore: cast_nullable_to_non_nullable
as int,maxSum: null == maxSum ? _self.maxSum : maxSum // ignore: cast_nullable_to_non_nullable
as int,minPeriod: null == minPeriod ? _self.minPeriod : minPeriod // ignore: cast_nullable_to_non_nullable
as int,maxPeriod: null == maxPeriod ? _self.maxPeriod : maxPeriod // ignore: cast_nullable_to_non_nullable
as int,psk: null == psk ? _self.psk : psk // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
