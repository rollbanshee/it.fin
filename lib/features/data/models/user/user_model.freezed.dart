// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModel {

 String get phone;@JsonKey(name: 'fio') String get fio;@JsonKey(name: 'birth') String get birthDate;@JsonKey(name: 'order') OrderModel? get order;@JsonKey(name: 'settings') SettingsModel get settings;@JsonKey(name: 'cards') List<CardModel> get cards;
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModelCopyWith<UserModel> get copyWith => _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModel&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.fio, fio) || other.fio == fio)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.order, order) || other.order == order)&&(identical(other.settings, settings) || other.settings == settings)&&const DeepCollectionEquality().equals(other.cards, cards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,phone,fio,birthDate,order,settings,const DeepCollectionEquality().hash(cards));

@override
String toString() {
  return 'UserModel(phone: $phone, fio: $fio, birthDate: $birthDate, order: $order, settings: $settings, cards: $cards)';
}


}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res>  {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) = _$UserModelCopyWithImpl;
@useResult
$Res call({
 String phone,@JsonKey(name: 'fio') String fio,@JsonKey(name: 'birth') String birthDate,@JsonKey(name: 'order') OrderModel? order,@JsonKey(name: 'settings') SettingsModel settings,@JsonKey(name: 'cards') List<CardModel> cards
});


$OrderModelCopyWith<$Res>? get order;$SettingsModelCopyWith<$Res> get settings;

}
/// @nodoc
class _$UserModelCopyWithImpl<$Res>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phone = null,Object? fio = null,Object? birthDate = null,Object? order = freezed,Object? settings = null,Object? cards = null,}) {
  return _then(_self.copyWith(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,fio: null == fio ? _self.fio : fio // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as OrderModel?,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as SettingsModel,cards: null == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<CardModel>,
  ));
}
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderModelCopyWith<$Res>? get order {
    if (_self.order == null) {
    return null;
  }

  return $OrderModelCopyWith<$Res>(_self.order!, (value) {
    return _then(_self.copyWith(order: value));
  });
}/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SettingsModelCopyWith<$Res> get settings {
  
  return $SettingsModelCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModel value)  $default,){
final _that = this;
switch (_that) {
case _UserModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phone, @JsonKey(name: 'fio')  String fio, @JsonKey(name: 'birth')  String birthDate, @JsonKey(name: 'order')  OrderModel? order, @JsonKey(name: 'settings')  SettingsModel settings, @JsonKey(name: 'cards')  List<CardModel> cards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.phone,_that.fio,_that.birthDate,_that.order,_that.settings,_that.cards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phone, @JsonKey(name: 'fio')  String fio, @JsonKey(name: 'birth')  String birthDate, @JsonKey(name: 'order')  OrderModel? order, @JsonKey(name: 'settings')  SettingsModel settings, @JsonKey(name: 'cards')  List<CardModel> cards)  $default,) {final _that = this;
switch (_that) {
case _UserModel():
return $default(_that.phone,_that.fio,_that.birthDate,_that.order,_that.settings,_that.cards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phone, @JsonKey(name: 'fio')  String fio, @JsonKey(name: 'birth')  String birthDate, @JsonKey(name: 'order')  OrderModel? order, @JsonKey(name: 'settings')  SettingsModel settings, @JsonKey(name: 'cards')  List<CardModel> cards)?  $default,) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.phone,_that.fio,_that.birthDate,_that.order,_that.settings,_that.cards);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModel implements UserModel {
  const _UserModel({this.phone = '', @JsonKey(name: 'fio') this.fio = '', @JsonKey(name: 'birth') this.birthDate = '', @JsonKey(name: 'order') this.order, @JsonKey(name: 'settings') this.settings = const SettingsModel(), @JsonKey(name: 'cards') final  List<CardModel> cards = const []}): _cards = cards;
  factory _UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

@override@JsonKey() final  String phone;
@override@JsonKey(name: 'fio') final  String fio;
@override@JsonKey(name: 'birth') final  String birthDate;
@override@JsonKey(name: 'order') final  OrderModel? order;
@override@JsonKey(name: 'settings') final  SettingsModel settings;
 final  List<CardModel> _cards;
@override@JsonKey(name: 'cards') List<CardModel> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}


/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModelCopyWith<_UserModel> get copyWith => __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModel&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.fio, fio) || other.fio == fio)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.order, order) || other.order == order)&&(identical(other.settings, settings) || other.settings == settings)&&const DeepCollectionEquality().equals(other._cards, _cards));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,phone,fio,birthDate,order,settings,const DeepCollectionEquality().hash(_cards));

@override
String toString() {
  return 'UserModel(phone: $phone, fio: $fio, birthDate: $birthDate, order: $order, settings: $settings, cards: $cards)';
}


}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res> implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(_UserModel value, $Res Function(_UserModel) _then) = __$UserModelCopyWithImpl;
@override @useResult
$Res call({
 String phone,@JsonKey(name: 'fio') String fio,@JsonKey(name: 'birth') String birthDate,@JsonKey(name: 'order') OrderModel? order,@JsonKey(name: 'settings') SettingsModel settings,@JsonKey(name: 'cards') List<CardModel> cards
});


@override $OrderModelCopyWith<$Res>? get order;@override $SettingsModelCopyWith<$Res> get settings;

}
/// @nodoc
class __$UserModelCopyWithImpl<$Res>
    implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phone = null,Object? fio = null,Object? birthDate = null,Object? order = freezed,Object? settings = null,Object? cards = null,}) {
  return _then(_UserModel(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,fio: null == fio ? _self.fio : fio // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as OrderModel?,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as SettingsModel,cards: null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<CardModel>,
  ));
}

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderModelCopyWith<$Res>? get order {
    if (_self.order == null) {
    return null;
  }

  return $OrderModelCopyWith<$Res>(_self.order!, (value) {
    return _then(_self.copyWith(order: value));
  });
}/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SettingsModelCopyWith<$Res> get settings {
  
  return $SettingsModelCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
