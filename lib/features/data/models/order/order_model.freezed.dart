// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderModel {

@JsonKey(name: 'amount') String get amount;@JsonKey(name: 'percents') String get percents;@JsonKey(name: 'psk') String get psk;@JsonKey(name: 'refund_amount') String get refundAmount;@JsonKey(name: 'order_number') String get orderNumber;@JsonKey(name: 'start_date') String get startDate;@JsonKey(name: 'end_date') String get endDate;@JsonKey(name: 'agreement') bool get loanTermsAccepted;
/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderModelCopyWith<OrderModel> get copyWith => _$OrderModelCopyWithImpl<OrderModel>(this as OrderModel, _$identity);

  /// Serializes this OrderModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderModel&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.percents, percents) || other.percents == percents)&&(identical(other.psk, psk) || other.psk == psk)&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.loanTermsAccepted, loanTermsAccepted) || other.loanTermsAccepted == loanTermsAccepted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,percents,psk,refundAmount,orderNumber,startDate,endDate,loanTermsAccepted);

@override
String toString() {
  return 'OrderModel(amount: $amount, percents: $percents, psk: $psk, refundAmount: $refundAmount, orderNumber: $orderNumber, startDate: $startDate, endDate: $endDate, loanTermsAccepted: $loanTermsAccepted)';
}


}

/// @nodoc
abstract mixin class $OrderModelCopyWith<$Res>  {
  factory $OrderModelCopyWith(OrderModel value, $Res Function(OrderModel) _then) = _$OrderModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'amount') String amount,@JsonKey(name: 'percents') String percents,@JsonKey(name: 'psk') String psk,@JsonKey(name: 'refund_amount') String refundAmount,@JsonKey(name: 'order_number') String orderNumber,@JsonKey(name: 'start_date') String startDate,@JsonKey(name: 'end_date') String endDate,@JsonKey(name: 'agreement') bool loanTermsAccepted
});




}
/// @nodoc
class _$OrderModelCopyWithImpl<$Res>
    implements $OrderModelCopyWith<$Res> {
  _$OrderModelCopyWithImpl(this._self, this._then);

  final OrderModel _self;
  final $Res Function(OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? percents = null,Object? psk = null,Object? refundAmount = null,Object? orderNumber = null,Object? startDate = null,Object? endDate = null,Object? loanTermsAccepted = null,}) {
  return _then(_self.copyWith(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,percents: null == percents ? _self.percents : percents // ignore: cast_nullable_to_non_nullable
as String,psk: null == psk ? _self.psk : psk // ignore: cast_nullable_to_non_nullable
as String,refundAmount: null == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as String,orderNumber: null == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,loanTermsAccepted: null == loanTermsAccepted ? _self.loanTermsAccepted : loanTermsAccepted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderModel].
extension OrderModelPatterns on OrderModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'amount')  String amount, @JsonKey(name: 'percents')  String percents, @JsonKey(name: 'psk')  String psk, @JsonKey(name: 'refund_amount')  String refundAmount, @JsonKey(name: 'order_number')  String orderNumber, @JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String endDate, @JsonKey(name: 'agreement')  bool loanTermsAccepted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.amount,_that.percents,_that.psk,_that.refundAmount,_that.orderNumber,_that.startDate,_that.endDate,_that.loanTermsAccepted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'amount')  String amount, @JsonKey(name: 'percents')  String percents, @JsonKey(name: 'psk')  String psk, @JsonKey(name: 'refund_amount')  String refundAmount, @JsonKey(name: 'order_number')  String orderNumber, @JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String endDate, @JsonKey(name: 'agreement')  bool loanTermsAccepted)  $default,) {final _that = this;
switch (_that) {
case _OrderModel():
return $default(_that.amount,_that.percents,_that.psk,_that.refundAmount,_that.orderNumber,_that.startDate,_that.endDate,_that.loanTermsAccepted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'amount')  String amount, @JsonKey(name: 'percents')  String percents, @JsonKey(name: 'psk')  String psk, @JsonKey(name: 'refund_amount')  String refundAmount, @JsonKey(name: 'order_number')  String orderNumber, @JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String endDate, @JsonKey(name: 'agreement')  bool loanTermsAccepted)?  $default,) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.amount,_that.percents,_that.psk,_that.refundAmount,_that.orderNumber,_that.startDate,_that.endDate,_that.loanTermsAccepted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderModel implements OrderModel {
  const _OrderModel({@JsonKey(name: 'amount') this.amount = '', @JsonKey(name: 'percents') this.percents = '', @JsonKey(name: 'psk') this.psk = '', @JsonKey(name: 'refund_amount') this.refundAmount = '', @JsonKey(name: 'order_number') this.orderNumber = '', @JsonKey(name: 'start_date') this.startDate = '', @JsonKey(name: 'end_date') this.endDate = '', @JsonKey(name: 'agreement') this.loanTermsAccepted = false});
  factory _OrderModel.fromJson(Map<String, dynamic> json) => _$OrderModelFromJson(json);

@override@JsonKey(name: 'amount') final  String amount;
@override@JsonKey(name: 'percents') final  String percents;
@override@JsonKey(name: 'psk') final  String psk;
@override@JsonKey(name: 'refund_amount') final  String refundAmount;
@override@JsonKey(name: 'order_number') final  String orderNumber;
@override@JsonKey(name: 'start_date') final  String startDate;
@override@JsonKey(name: 'end_date') final  String endDate;
@override@JsonKey(name: 'agreement') final  bool loanTermsAccepted;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderModelCopyWith<_OrderModel> get copyWith => __$OrderModelCopyWithImpl<_OrderModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderModel&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.percents, percents) || other.percents == percents)&&(identical(other.psk, psk) || other.psk == psk)&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount)&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.loanTermsAccepted, loanTermsAccepted) || other.loanTermsAccepted == loanTermsAccepted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,percents,psk,refundAmount,orderNumber,startDate,endDate,loanTermsAccepted);

@override
String toString() {
  return 'OrderModel(amount: $amount, percents: $percents, psk: $psk, refundAmount: $refundAmount, orderNumber: $orderNumber, startDate: $startDate, endDate: $endDate, loanTermsAccepted: $loanTermsAccepted)';
}


}

/// @nodoc
abstract mixin class _$OrderModelCopyWith<$Res> implements $OrderModelCopyWith<$Res> {
  factory _$OrderModelCopyWith(_OrderModel value, $Res Function(_OrderModel) _then) = __$OrderModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'amount') String amount,@JsonKey(name: 'percents') String percents,@JsonKey(name: 'psk') String psk,@JsonKey(name: 'refund_amount') String refundAmount,@JsonKey(name: 'order_number') String orderNumber,@JsonKey(name: 'start_date') String startDate,@JsonKey(name: 'end_date') String endDate,@JsonKey(name: 'agreement') bool loanTermsAccepted
});




}
/// @nodoc
class __$OrderModelCopyWithImpl<$Res>
    implements _$OrderModelCopyWith<$Res> {
  __$OrderModelCopyWithImpl(this._self, this._then);

  final _OrderModel _self;
  final $Res Function(_OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? percents = null,Object? psk = null,Object? refundAmount = null,Object? orderNumber = null,Object? startDate = null,Object? endDate = null,Object? loanTermsAccepted = null,}) {
  return _then(_OrderModel(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,percents: null == percents ? _self.percents : percents // ignore: cast_nullable_to_non_nullable
as String,psk: null == psk ? _self.psk : psk // ignore: cast_nullable_to_non_nullable
as String,refundAmount: null == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as String,orderNumber: null == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,loanTermsAccepted: null == loanTermsAccepted ? _self.loanTermsAccepted : loanTermsAccepted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
