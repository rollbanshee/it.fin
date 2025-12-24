// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contacts_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContactsModel {

@JsonKey(name: 'company_name') String get companyName;@JsonKey(name: 'phone_number') String get phoneNumber;@JsonKey(name: 'min_age') String get minAge;@JsonKey(name: 'email') String get email;@JsonKey(name: 'inn') String get inn;@JsonKey(name: 'ogrn') String get ogrn;
/// Create a copy of ContactsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactsModelCopyWith<ContactsModel> get copyWith => _$ContactsModelCopyWithImpl<ContactsModel>(this as ContactsModel, _$identity);

  /// Serializes this ContactsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactsModel&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.minAge, minAge) || other.minAge == minAge)&&(identical(other.email, email) || other.email == email)&&(identical(other.inn, inn) || other.inn == inn)&&(identical(other.ogrn, ogrn) || other.ogrn == ogrn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,companyName,phoneNumber,minAge,email,inn,ogrn);

@override
String toString() {
  return 'ContactsModel(companyName: $companyName, phoneNumber: $phoneNumber, minAge: $minAge, email: $email, inn: $inn, ogrn: $ogrn)';
}


}

/// @nodoc
abstract mixin class $ContactsModelCopyWith<$Res>  {
  factory $ContactsModelCopyWith(ContactsModel value, $Res Function(ContactsModel) _then) = _$ContactsModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'company_name') String companyName,@JsonKey(name: 'phone_number') String phoneNumber,@JsonKey(name: 'min_age') String minAge,@JsonKey(name: 'email') String email,@JsonKey(name: 'inn') String inn,@JsonKey(name: 'ogrn') String ogrn
});




}
/// @nodoc
class _$ContactsModelCopyWithImpl<$Res>
    implements $ContactsModelCopyWith<$Res> {
  _$ContactsModelCopyWithImpl(this._self, this._then);

  final ContactsModel _self;
  final $Res Function(ContactsModel) _then;

/// Create a copy of ContactsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? companyName = null,Object? phoneNumber = null,Object? minAge = null,Object? email = null,Object? inn = null,Object? ogrn = null,}) {
  return _then(_self.copyWith(
companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,minAge: null == minAge ? _self.minAge : minAge // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,inn: null == inn ? _self.inn : inn // ignore: cast_nullable_to_non_nullable
as String,ogrn: null == ogrn ? _self.ogrn : ogrn // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactsModel].
extension ContactsModelPatterns on ContactsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactsModel value)  $default,){
final _that = this;
switch (_that) {
case _ContactsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactsModel value)?  $default,){
final _that = this;
switch (_that) {
case _ContactsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'company_name')  String companyName, @JsonKey(name: 'phone_number')  String phoneNumber, @JsonKey(name: 'min_age')  String minAge, @JsonKey(name: 'email')  String email, @JsonKey(name: 'inn')  String inn, @JsonKey(name: 'ogrn')  String ogrn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactsModel() when $default != null:
return $default(_that.companyName,_that.phoneNumber,_that.minAge,_that.email,_that.inn,_that.ogrn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'company_name')  String companyName, @JsonKey(name: 'phone_number')  String phoneNumber, @JsonKey(name: 'min_age')  String minAge, @JsonKey(name: 'email')  String email, @JsonKey(name: 'inn')  String inn, @JsonKey(name: 'ogrn')  String ogrn)  $default,) {final _that = this;
switch (_that) {
case _ContactsModel():
return $default(_that.companyName,_that.phoneNumber,_that.minAge,_that.email,_that.inn,_that.ogrn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'company_name')  String companyName, @JsonKey(name: 'phone_number')  String phoneNumber, @JsonKey(name: 'min_age')  String minAge, @JsonKey(name: 'email')  String email, @JsonKey(name: 'inn')  String inn, @JsonKey(name: 'ogrn')  String ogrn)?  $default,) {final _that = this;
switch (_that) {
case _ContactsModel() when $default != null:
return $default(_that.companyName,_that.phoneNumber,_that.minAge,_that.email,_that.inn,_that.ogrn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContactsModel implements ContactsModel {
  const _ContactsModel({@JsonKey(name: 'company_name') this.companyName = '', @JsonKey(name: 'phone_number') this.phoneNumber = '', @JsonKey(name: 'min_age') this.minAge = '', @JsonKey(name: 'email') this.email = '', @JsonKey(name: 'inn') this.inn = '', @JsonKey(name: 'ogrn') this.ogrn = ''});
  factory _ContactsModel.fromJson(Map<String, dynamic> json) => _$ContactsModelFromJson(json);

@override@JsonKey(name: 'company_name') final  String companyName;
@override@JsonKey(name: 'phone_number') final  String phoneNumber;
@override@JsonKey(name: 'min_age') final  String minAge;
@override@JsonKey(name: 'email') final  String email;
@override@JsonKey(name: 'inn') final  String inn;
@override@JsonKey(name: 'ogrn') final  String ogrn;

/// Create a copy of ContactsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactsModelCopyWith<_ContactsModel> get copyWith => __$ContactsModelCopyWithImpl<_ContactsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactsModel&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.minAge, minAge) || other.minAge == minAge)&&(identical(other.email, email) || other.email == email)&&(identical(other.inn, inn) || other.inn == inn)&&(identical(other.ogrn, ogrn) || other.ogrn == ogrn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,companyName,phoneNumber,minAge,email,inn,ogrn);

@override
String toString() {
  return 'ContactsModel(companyName: $companyName, phoneNumber: $phoneNumber, minAge: $minAge, email: $email, inn: $inn, ogrn: $ogrn)';
}


}

/// @nodoc
abstract mixin class _$ContactsModelCopyWith<$Res> implements $ContactsModelCopyWith<$Res> {
  factory _$ContactsModelCopyWith(_ContactsModel value, $Res Function(_ContactsModel) _then) = __$ContactsModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'company_name') String companyName,@JsonKey(name: 'phone_number') String phoneNumber,@JsonKey(name: 'min_age') String minAge,@JsonKey(name: 'email') String email,@JsonKey(name: 'inn') String inn,@JsonKey(name: 'ogrn') String ogrn
});




}
/// @nodoc
class __$ContactsModelCopyWithImpl<$Res>
    implements _$ContactsModelCopyWith<$Res> {
  __$ContactsModelCopyWithImpl(this._self, this._then);

  final _ContactsModel _self;
  final $Res Function(_ContactsModel) _then;

/// Create a copy of ContactsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? companyName = null,Object? phoneNumber = null,Object? minAge = null,Object? email = null,Object? inn = null,Object? ogrn = null,}) {
  return _then(_ContactsModel(
companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,minAge: null == minAge ? _self.minAge : minAge // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,inn: null == inn ? _self.inn : inn // ignore: cast_nullable_to_non_nullable
as String,ogrn: null == ogrn ? _self.ogrn : ogrn // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
