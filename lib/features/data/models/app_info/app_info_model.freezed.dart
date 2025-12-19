// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_info_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppInfoModel {

@JsonKey(name: 'cloaca_ver') String get name;@JsonKey(name: 'cloaca_build') String get build;@JsonKey(name: 'min_percent') int get minPercent;@JsonKey(name: 'max_percent') int get maxPercent;@JsonKey(name: 'min_period') int get minPeriod;@JsonKey(name: 'max_period') int get maxPeriod;@JsonKey(name: 'reg_phone_number') String get regPhoneNumber;@JsonKey(name: 'reg_sms_code') String get regSmsCode;@JsonKey(name: 'auth_phone_number') String get authPhoneNumber;@JsonKey(name: 'auth_sms_code') String get authSmsCode;@JsonKey(name: 'me') UserModel get user;@JsonKey(name: 'order') OrderModel get order;@JsonKey(name: 'calculator') CalcModel get calculator;@JsonKey(name: 'docs') List<DocModel> get docs;@JsonKey(name: 'payments') List<PaymentModel> get payments;
/// Create a copy of AppInfoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppInfoModelCopyWith<AppInfoModel> get copyWith => _$AppInfoModelCopyWithImpl<AppInfoModel>(this as AppInfoModel, _$identity);

  /// Serializes this AppInfoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppInfoModel&&(identical(other.name, name) || other.name == name)&&(identical(other.build, build) || other.build == build)&&(identical(other.minPercent, minPercent) || other.minPercent == minPercent)&&(identical(other.maxPercent, maxPercent) || other.maxPercent == maxPercent)&&(identical(other.minPeriod, minPeriod) || other.minPeriod == minPeriod)&&(identical(other.maxPeriod, maxPeriod) || other.maxPeriod == maxPeriod)&&(identical(other.regPhoneNumber, regPhoneNumber) || other.regPhoneNumber == regPhoneNumber)&&(identical(other.regSmsCode, regSmsCode) || other.regSmsCode == regSmsCode)&&(identical(other.authPhoneNumber, authPhoneNumber) || other.authPhoneNumber == authPhoneNumber)&&(identical(other.authSmsCode, authSmsCode) || other.authSmsCode == authSmsCode)&&(identical(other.user, user) || other.user == user)&&(identical(other.order, order) || other.order == order)&&(identical(other.calculator, calculator) || other.calculator == calculator)&&const DeepCollectionEquality().equals(other.docs, docs)&&const DeepCollectionEquality().equals(other.payments, payments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,build,minPercent,maxPercent,minPeriod,maxPeriod,regPhoneNumber,regSmsCode,authPhoneNumber,authSmsCode,user,order,calculator,const DeepCollectionEquality().hash(docs),const DeepCollectionEquality().hash(payments));

@override
String toString() {
  return 'AppInfoModel(name: $name, build: $build, minPercent: $minPercent, maxPercent: $maxPercent, minPeriod: $minPeriod, maxPeriod: $maxPeriod, regPhoneNumber: $regPhoneNumber, regSmsCode: $regSmsCode, authPhoneNumber: $authPhoneNumber, authSmsCode: $authSmsCode, user: $user, order: $order, calculator: $calculator, docs: $docs, payments: $payments)';
}


}

/// @nodoc
abstract mixin class $AppInfoModelCopyWith<$Res>  {
  factory $AppInfoModelCopyWith(AppInfoModel value, $Res Function(AppInfoModel) _then) = _$AppInfoModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'cloaca_ver') String name,@JsonKey(name: 'cloaca_build') String build,@JsonKey(name: 'min_percent') int minPercent,@JsonKey(name: 'max_percent') int maxPercent,@JsonKey(name: 'min_period') int minPeriod,@JsonKey(name: 'max_period') int maxPeriod,@JsonKey(name: 'reg_phone_number') String regPhoneNumber,@JsonKey(name: 'reg_sms_code') String regSmsCode,@JsonKey(name: 'auth_phone_number') String authPhoneNumber,@JsonKey(name: 'auth_sms_code') String authSmsCode,@JsonKey(name: 'me') UserModel user,@JsonKey(name: 'order') OrderModel order,@JsonKey(name: 'calculator') CalcModel calculator,@JsonKey(name: 'docs') List<DocModel> docs,@JsonKey(name: 'payments') List<PaymentModel> payments
});


$UserModelCopyWith<$Res> get user;$OrderModelCopyWith<$Res> get order;$CalcModelCopyWith<$Res> get calculator;

}
/// @nodoc
class _$AppInfoModelCopyWithImpl<$Res>
    implements $AppInfoModelCopyWith<$Res> {
  _$AppInfoModelCopyWithImpl(this._self, this._then);

  final AppInfoModel _self;
  final $Res Function(AppInfoModel) _then;

/// Create a copy of AppInfoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? build = null,Object? minPercent = null,Object? maxPercent = null,Object? minPeriod = null,Object? maxPeriod = null,Object? regPhoneNumber = null,Object? regSmsCode = null,Object? authPhoneNumber = null,Object? authSmsCode = null,Object? user = null,Object? order = null,Object? calculator = null,Object? docs = null,Object? payments = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,build: null == build ? _self.build : build // ignore: cast_nullable_to_non_nullable
as String,minPercent: null == minPercent ? _self.minPercent : minPercent // ignore: cast_nullable_to_non_nullable
as int,maxPercent: null == maxPercent ? _self.maxPercent : maxPercent // ignore: cast_nullable_to_non_nullable
as int,minPeriod: null == minPeriod ? _self.minPeriod : minPeriod // ignore: cast_nullable_to_non_nullable
as int,maxPeriod: null == maxPeriod ? _self.maxPeriod : maxPeriod // ignore: cast_nullable_to_non_nullable
as int,regPhoneNumber: null == regPhoneNumber ? _self.regPhoneNumber : regPhoneNumber // ignore: cast_nullable_to_non_nullable
as String,regSmsCode: null == regSmsCode ? _self.regSmsCode : regSmsCode // ignore: cast_nullable_to_non_nullable
as String,authPhoneNumber: null == authPhoneNumber ? _self.authPhoneNumber : authPhoneNumber // ignore: cast_nullable_to_non_nullable
as String,authSmsCode: null == authSmsCode ? _self.authSmsCode : authSmsCode // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as OrderModel,calculator: null == calculator ? _self.calculator : calculator // ignore: cast_nullable_to_non_nullable
as CalcModel,docs: null == docs ? _self.docs : docs // ignore: cast_nullable_to_non_nullable
as List<DocModel>,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as List<PaymentModel>,
  ));
}
/// Create a copy of AppInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AppInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderModelCopyWith<$Res> get order {
  
  return $OrderModelCopyWith<$Res>(_self.order, (value) {
    return _then(_self.copyWith(order: value));
  });
}/// Create a copy of AppInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalcModelCopyWith<$Res> get calculator {
  
  return $CalcModelCopyWith<$Res>(_self.calculator, (value) {
    return _then(_self.copyWith(calculator: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppInfoModel].
extension AppInfoModelPatterns on AppInfoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppInfoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppInfoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppInfoModel value)  $default,){
final _that = this;
switch (_that) {
case _AppInfoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppInfoModel value)?  $default,){
final _that = this;
switch (_that) {
case _AppInfoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'cloaca_ver')  String name, @JsonKey(name: 'cloaca_build')  String build, @JsonKey(name: 'min_percent')  int minPercent, @JsonKey(name: 'max_percent')  int maxPercent, @JsonKey(name: 'min_period')  int minPeriod, @JsonKey(name: 'max_period')  int maxPeriod, @JsonKey(name: 'reg_phone_number')  String regPhoneNumber, @JsonKey(name: 'reg_sms_code')  String regSmsCode, @JsonKey(name: 'auth_phone_number')  String authPhoneNumber, @JsonKey(name: 'auth_sms_code')  String authSmsCode, @JsonKey(name: 'me')  UserModel user, @JsonKey(name: 'order')  OrderModel order, @JsonKey(name: 'calculator')  CalcModel calculator, @JsonKey(name: 'docs')  List<DocModel> docs, @JsonKey(name: 'payments')  List<PaymentModel> payments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppInfoModel() when $default != null:
return $default(_that.name,_that.build,_that.minPercent,_that.maxPercent,_that.minPeriod,_that.maxPeriod,_that.regPhoneNumber,_that.regSmsCode,_that.authPhoneNumber,_that.authSmsCode,_that.user,_that.order,_that.calculator,_that.docs,_that.payments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'cloaca_ver')  String name, @JsonKey(name: 'cloaca_build')  String build, @JsonKey(name: 'min_percent')  int minPercent, @JsonKey(name: 'max_percent')  int maxPercent, @JsonKey(name: 'min_period')  int minPeriod, @JsonKey(name: 'max_period')  int maxPeriod, @JsonKey(name: 'reg_phone_number')  String regPhoneNumber, @JsonKey(name: 'reg_sms_code')  String regSmsCode, @JsonKey(name: 'auth_phone_number')  String authPhoneNumber, @JsonKey(name: 'auth_sms_code')  String authSmsCode, @JsonKey(name: 'me')  UserModel user, @JsonKey(name: 'order')  OrderModel order, @JsonKey(name: 'calculator')  CalcModel calculator, @JsonKey(name: 'docs')  List<DocModel> docs, @JsonKey(name: 'payments')  List<PaymentModel> payments)  $default,) {final _that = this;
switch (_that) {
case _AppInfoModel():
return $default(_that.name,_that.build,_that.minPercent,_that.maxPercent,_that.minPeriod,_that.maxPeriod,_that.regPhoneNumber,_that.regSmsCode,_that.authPhoneNumber,_that.authSmsCode,_that.user,_that.order,_that.calculator,_that.docs,_that.payments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'cloaca_ver')  String name, @JsonKey(name: 'cloaca_build')  String build, @JsonKey(name: 'min_percent')  int minPercent, @JsonKey(name: 'max_percent')  int maxPercent, @JsonKey(name: 'min_period')  int minPeriod, @JsonKey(name: 'max_period')  int maxPeriod, @JsonKey(name: 'reg_phone_number')  String regPhoneNumber, @JsonKey(name: 'reg_sms_code')  String regSmsCode, @JsonKey(name: 'auth_phone_number')  String authPhoneNumber, @JsonKey(name: 'auth_sms_code')  String authSmsCode, @JsonKey(name: 'me')  UserModel user, @JsonKey(name: 'order')  OrderModel order, @JsonKey(name: 'calculator')  CalcModel calculator, @JsonKey(name: 'docs')  List<DocModel> docs, @JsonKey(name: 'payments')  List<PaymentModel> payments)?  $default,) {final _that = this;
switch (_that) {
case _AppInfoModel() when $default != null:
return $default(_that.name,_that.build,_that.minPercent,_that.maxPercent,_that.minPeriod,_that.maxPeriod,_that.regPhoneNumber,_that.regSmsCode,_that.authPhoneNumber,_that.authSmsCode,_that.user,_that.order,_that.calculator,_that.docs,_that.payments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppInfoModel implements AppInfoModel {
  const _AppInfoModel({@JsonKey(name: 'cloaca_ver') this.name = '', @JsonKey(name: 'cloaca_build') this.build = '', @JsonKey(name: 'min_percent') this.minPercent = 0, @JsonKey(name: 'max_percent') this.maxPercent = 30, @JsonKey(name: 'min_period') this.minPeriod = 61, @JsonKey(name: 'max_period') this.maxPeriod = 365, @JsonKey(name: 'reg_phone_number') this.regPhoneNumber = '', @JsonKey(name: 'reg_sms_code') this.regSmsCode = '', @JsonKey(name: 'auth_phone_number') this.authPhoneNumber = '', @JsonKey(name: 'auth_sms_code') this.authSmsCode = '', @JsonKey(name: 'me') this.user = const UserModel(), @JsonKey(name: 'order') this.order = const OrderModel(), @JsonKey(name: 'calculator') this.calculator = const CalcModel(), @JsonKey(name: 'docs') final  List<DocModel> docs = const [], @JsonKey(name: 'payments') final  List<PaymentModel> payments = const []}): _docs = docs,_payments = payments;
  factory _AppInfoModel.fromJson(Map<String, dynamic> json) => _$AppInfoModelFromJson(json);

@override@JsonKey(name: 'cloaca_ver') final  String name;
@override@JsonKey(name: 'cloaca_build') final  String build;
@override@JsonKey(name: 'min_percent') final  int minPercent;
@override@JsonKey(name: 'max_percent') final  int maxPercent;
@override@JsonKey(name: 'min_period') final  int minPeriod;
@override@JsonKey(name: 'max_period') final  int maxPeriod;
@override@JsonKey(name: 'reg_phone_number') final  String regPhoneNumber;
@override@JsonKey(name: 'reg_sms_code') final  String regSmsCode;
@override@JsonKey(name: 'auth_phone_number') final  String authPhoneNumber;
@override@JsonKey(name: 'auth_sms_code') final  String authSmsCode;
@override@JsonKey(name: 'me') final  UserModel user;
@override@JsonKey(name: 'order') final  OrderModel order;
@override@JsonKey(name: 'calculator') final  CalcModel calculator;
 final  List<DocModel> _docs;
@override@JsonKey(name: 'docs') List<DocModel> get docs {
  if (_docs is EqualUnmodifiableListView) return _docs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_docs);
}

 final  List<PaymentModel> _payments;
@override@JsonKey(name: 'payments') List<PaymentModel> get payments {
  if (_payments is EqualUnmodifiableListView) return _payments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_payments);
}


/// Create a copy of AppInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppInfoModelCopyWith<_AppInfoModel> get copyWith => __$AppInfoModelCopyWithImpl<_AppInfoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppInfoModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppInfoModel&&(identical(other.name, name) || other.name == name)&&(identical(other.build, build) || other.build == build)&&(identical(other.minPercent, minPercent) || other.minPercent == minPercent)&&(identical(other.maxPercent, maxPercent) || other.maxPercent == maxPercent)&&(identical(other.minPeriod, minPeriod) || other.minPeriod == minPeriod)&&(identical(other.maxPeriod, maxPeriod) || other.maxPeriod == maxPeriod)&&(identical(other.regPhoneNumber, regPhoneNumber) || other.regPhoneNumber == regPhoneNumber)&&(identical(other.regSmsCode, regSmsCode) || other.regSmsCode == regSmsCode)&&(identical(other.authPhoneNumber, authPhoneNumber) || other.authPhoneNumber == authPhoneNumber)&&(identical(other.authSmsCode, authSmsCode) || other.authSmsCode == authSmsCode)&&(identical(other.user, user) || other.user == user)&&(identical(other.order, order) || other.order == order)&&(identical(other.calculator, calculator) || other.calculator == calculator)&&const DeepCollectionEquality().equals(other._docs, _docs)&&const DeepCollectionEquality().equals(other._payments, _payments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,build,minPercent,maxPercent,minPeriod,maxPeriod,regPhoneNumber,regSmsCode,authPhoneNumber,authSmsCode,user,order,calculator,const DeepCollectionEquality().hash(_docs),const DeepCollectionEquality().hash(_payments));

@override
String toString() {
  return 'AppInfoModel(name: $name, build: $build, minPercent: $minPercent, maxPercent: $maxPercent, minPeriod: $minPeriod, maxPeriod: $maxPeriod, regPhoneNumber: $regPhoneNumber, regSmsCode: $regSmsCode, authPhoneNumber: $authPhoneNumber, authSmsCode: $authSmsCode, user: $user, order: $order, calculator: $calculator, docs: $docs, payments: $payments)';
}


}

/// @nodoc
abstract mixin class _$AppInfoModelCopyWith<$Res> implements $AppInfoModelCopyWith<$Res> {
  factory _$AppInfoModelCopyWith(_AppInfoModel value, $Res Function(_AppInfoModel) _then) = __$AppInfoModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'cloaca_ver') String name,@JsonKey(name: 'cloaca_build') String build,@JsonKey(name: 'min_percent') int minPercent,@JsonKey(name: 'max_percent') int maxPercent,@JsonKey(name: 'min_period') int minPeriod,@JsonKey(name: 'max_period') int maxPeriod,@JsonKey(name: 'reg_phone_number') String regPhoneNumber,@JsonKey(name: 'reg_sms_code') String regSmsCode,@JsonKey(name: 'auth_phone_number') String authPhoneNumber,@JsonKey(name: 'auth_sms_code') String authSmsCode,@JsonKey(name: 'me') UserModel user,@JsonKey(name: 'order') OrderModel order,@JsonKey(name: 'calculator') CalcModel calculator,@JsonKey(name: 'docs') List<DocModel> docs,@JsonKey(name: 'payments') List<PaymentModel> payments
});


@override $UserModelCopyWith<$Res> get user;@override $OrderModelCopyWith<$Res> get order;@override $CalcModelCopyWith<$Res> get calculator;

}
/// @nodoc
class __$AppInfoModelCopyWithImpl<$Res>
    implements _$AppInfoModelCopyWith<$Res> {
  __$AppInfoModelCopyWithImpl(this._self, this._then);

  final _AppInfoModel _self;
  final $Res Function(_AppInfoModel) _then;

/// Create a copy of AppInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? build = null,Object? minPercent = null,Object? maxPercent = null,Object? minPeriod = null,Object? maxPeriod = null,Object? regPhoneNumber = null,Object? regSmsCode = null,Object? authPhoneNumber = null,Object? authSmsCode = null,Object? user = null,Object? order = null,Object? calculator = null,Object? docs = null,Object? payments = null,}) {
  return _then(_AppInfoModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,build: null == build ? _self.build : build // ignore: cast_nullable_to_non_nullable
as String,minPercent: null == minPercent ? _self.minPercent : minPercent // ignore: cast_nullable_to_non_nullable
as int,maxPercent: null == maxPercent ? _self.maxPercent : maxPercent // ignore: cast_nullable_to_non_nullable
as int,minPeriod: null == minPeriod ? _self.minPeriod : minPeriod // ignore: cast_nullable_to_non_nullable
as int,maxPeriod: null == maxPeriod ? _self.maxPeriod : maxPeriod // ignore: cast_nullable_to_non_nullable
as int,regPhoneNumber: null == regPhoneNumber ? _self.regPhoneNumber : regPhoneNumber // ignore: cast_nullable_to_non_nullable
as String,regSmsCode: null == regSmsCode ? _self.regSmsCode : regSmsCode // ignore: cast_nullable_to_non_nullable
as String,authPhoneNumber: null == authPhoneNumber ? _self.authPhoneNumber : authPhoneNumber // ignore: cast_nullable_to_non_nullable
as String,authSmsCode: null == authSmsCode ? _self.authSmsCode : authSmsCode // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as OrderModel,calculator: null == calculator ? _self.calculator : calculator // ignore: cast_nullable_to_non_nullable
as CalcModel,docs: null == docs ? _self._docs : docs // ignore: cast_nullable_to_non_nullable
as List<DocModel>,payments: null == payments ? _self._payments : payments // ignore: cast_nullable_to_non_nullable
as List<PaymentModel>,
  ));
}

/// Create a copy of AppInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AppInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderModelCopyWith<$Res> get order {
  
  return $OrderModelCopyWith<$Res>(_self.order, (value) {
    return _then(_self.copyWith(order: value));
  });
}/// Create a copy of AppInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalcModelCopyWith<$Res> get calculator {
  
  return $CalcModelCopyWith<$Res>(_self.calculator, (value) {
    return _then(_self.copyWith(calculator: value));
  });
}
}

// dart format on
