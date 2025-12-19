// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
PaymentModel _$PaymentModelFromJson(
  Map<String, dynamic> json
) {
    return _PaymentScheduleModel.fromJson(
      json
    );
}

/// @nodoc
mixin _$PaymentModel {

@JsonKey(name: 'date') String get title;@JsonKey(name: 'amount') String get amount;
/// Create a copy of PaymentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentModelCopyWith<PaymentModel> get copyWith => _$PaymentModelCopyWithImpl<PaymentModel>(this as PaymentModel, _$identity);

  /// Serializes this PaymentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentModel&&(identical(other.title, title) || other.title == title)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,amount);

@override
String toString() {
  return 'PaymentModel(title: $title, amount: $amount)';
}


}

/// @nodoc
abstract mixin class $PaymentModelCopyWith<$Res>  {
  factory $PaymentModelCopyWith(PaymentModel value, $Res Function(PaymentModel) _then) = _$PaymentModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'date') String title,@JsonKey(name: 'amount') String amount
});




}
/// @nodoc
class _$PaymentModelCopyWithImpl<$Res>
    implements $PaymentModelCopyWith<$Res> {
  _$PaymentModelCopyWithImpl(this._self, this._then);

  final PaymentModel _self;
  final $Res Function(PaymentModel) _then;

/// Create a copy of PaymentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? amount = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentModel].
extension PaymentModelPatterns on PaymentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentScheduleModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentScheduleModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentScheduleModel value)  $default,){
final _that = this;
switch (_that) {
case _PaymentScheduleModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentScheduleModel value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentScheduleModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'date')  String title, @JsonKey(name: 'amount')  String amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentScheduleModel() when $default != null:
return $default(_that.title,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'date')  String title, @JsonKey(name: 'amount')  String amount)  $default,) {final _that = this;
switch (_that) {
case _PaymentScheduleModel():
return $default(_that.title,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'date')  String title, @JsonKey(name: 'amount')  String amount)?  $default,) {final _that = this;
switch (_that) {
case _PaymentScheduleModel() when $default != null:
return $default(_that.title,_that.amount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentScheduleModel implements PaymentModel {
  const _PaymentScheduleModel({@JsonKey(name: 'date') this.title = '', @JsonKey(name: 'amount') this.amount = ''});
  factory _PaymentScheduleModel.fromJson(Map<String, dynamic> json) => _$PaymentScheduleModelFromJson(json);

@override@JsonKey(name: 'date') final  String title;
@override@JsonKey(name: 'amount') final  String amount;

/// Create a copy of PaymentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentScheduleModelCopyWith<_PaymentScheduleModel> get copyWith => __$PaymentScheduleModelCopyWithImpl<_PaymentScheduleModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentScheduleModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentScheduleModel&&(identical(other.title, title) || other.title == title)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,amount);

@override
String toString() {
  return 'PaymentModel(title: $title, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$PaymentScheduleModelCopyWith<$Res> implements $PaymentModelCopyWith<$Res> {
  factory _$PaymentScheduleModelCopyWith(_PaymentScheduleModel value, $Res Function(_PaymentScheduleModel) _then) = __$PaymentScheduleModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'date') String title,@JsonKey(name: 'amount') String amount
});




}
/// @nodoc
class __$PaymentScheduleModelCopyWithImpl<$Res>
    implements _$PaymentScheduleModelCopyWith<$Res> {
  __$PaymentScheduleModelCopyWithImpl(this._self, this._then);

  final _PaymentScheduleModel _self;
  final $Res Function(_PaymentScheduleModel) _then;

/// Create a copy of PaymentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? amount = null,}) {
  return _then(_PaymentScheduleModel(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
