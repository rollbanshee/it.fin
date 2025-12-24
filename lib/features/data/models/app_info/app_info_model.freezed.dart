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

@JsonKey(name: 'cloaca_ver') String get name;@JsonKey(name: 'cloaca_build') String get build;@JsonKey(name: 'reg_phone_number') String get regPhoneNumber;@JsonKey(name: 'reg_sms_code') String get regSmsCode;@JsonKey(name: 'auth_phone_number') String get authPhoneNumber;@JsonKey(name: 'auth_sms_code') String get authSmsCode;@JsonKey(name: 'privacy_policy_url') String get privacyPolicyUrl;@JsonKey(name: 'personal_data_url') String get personalDataUrl;@JsonKey(name: 'user') UserModel get user;@JsonKey(name: 'contacts') ContactsModel get contacts;@JsonKey(name: 'calculator') CalcModel get calculator;@JsonKey(name: 'docs') List<DocModel> get docs;
/// Create a copy of AppInfoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppInfoModelCopyWith<AppInfoModel> get copyWith => _$AppInfoModelCopyWithImpl<AppInfoModel>(this as AppInfoModel, _$identity);

  /// Serializes this AppInfoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppInfoModel&&(identical(other.name, name) || other.name == name)&&(identical(other.build, build) || other.build == build)&&(identical(other.regPhoneNumber, regPhoneNumber) || other.regPhoneNumber == regPhoneNumber)&&(identical(other.regSmsCode, regSmsCode) || other.regSmsCode == regSmsCode)&&(identical(other.authPhoneNumber, authPhoneNumber) || other.authPhoneNumber == authPhoneNumber)&&(identical(other.authSmsCode, authSmsCode) || other.authSmsCode == authSmsCode)&&(identical(other.privacyPolicyUrl, privacyPolicyUrl) || other.privacyPolicyUrl == privacyPolicyUrl)&&(identical(other.personalDataUrl, personalDataUrl) || other.personalDataUrl == personalDataUrl)&&(identical(other.user, user) || other.user == user)&&(identical(other.contacts, contacts) || other.contacts == contacts)&&(identical(other.calculator, calculator) || other.calculator == calculator)&&const DeepCollectionEquality().equals(other.docs, docs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,build,regPhoneNumber,regSmsCode,authPhoneNumber,authSmsCode,privacyPolicyUrl,personalDataUrl,user,contacts,calculator,const DeepCollectionEquality().hash(docs));

@override
String toString() {
  return 'AppInfoModel(name: $name, build: $build, regPhoneNumber: $regPhoneNumber, regSmsCode: $regSmsCode, authPhoneNumber: $authPhoneNumber, authSmsCode: $authSmsCode, privacyPolicyUrl: $privacyPolicyUrl, personalDataUrl: $personalDataUrl, user: $user, contacts: $contacts, calculator: $calculator, docs: $docs)';
}


}

/// @nodoc
abstract mixin class $AppInfoModelCopyWith<$Res>  {
  factory $AppInfoModelCopyWith(AppInfoModel value, $Res Function(AppInfoModel) _then) = _$AppInfoModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'cloaca_ver') String name,@JsonKey(name: 'cloaca_build') String build,@JsonKey(name: 'reg_phone_number') String regPhoneNumber,@JsonKey(name: 'reg_sms_code') String regSmsCode,@JsonKey(name: 'auth_phone_number') String authPhoneNumber,@JsonKey(name: 'auth_sms_code') String authSmsCode,@JsonKey(name: 'privacy_policy_url') String privacyPolicyUrl,@JsonKey(name: 'personal_data_url') String personalDataUrl,@JsonKey(name: 'user') UserModel user,@JsonKey(name: 'contacts') ContactsModel contacts,@JsonKey(name: 'calculator') CalcModel calculator,@JsonKey(name: 'docs') List<DocModel> docs
});


$UserModelCopyWith<$Res> get user;$ContactsModelCopyWith<$Res> get contacts;$CalcModelCopyWith<$Res> get calculator;

}
/// @nodoc
class _$AppInfoModelCopyWithImpl<$Res>
    implements $AppInfoModelCopyWith<$Res> {
  _$AppInfoModelCopyWithImpl(this._self, this._then);

  final AppInfoModel _self;
  final $Res Function(AppInfoModel) _then;

/// Create a copy of AppInfoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? build = null,Object? regPhoneNumber = null,Object? regSmsCode = null,Object? authPhoneNumber = null,Object? authSmsCode = null,Object? privacyPolicyUrl = null,Object? personalDataUrl = null,Object? user = null,Object? contacts = null,Object? calculator = null,Object? docs = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,build: null == build ? _self.build : build // ignore: cast_nullable_to_non_nullable
as String,regPhoneNumber: null == regPhoneNumber ? _self.regPhoneNumber : regPhoneNumber // ignore: cast_nullable_to_non_nullable
as String,regSmsCode: null == regSmsCode ? _self.regSmsCode : regSmsCode // ignore: cast_nullable_to_non_nullable
as String,authPhoneNumber: null == authPhoneNumber ? _self.authPhoneNumber : authPhoneNumber // ignore: cast_nullable_to_non_nullable
as String,authSmsCode: null == authSmsCode ? _self.authSmsCode : authSmsCode // ignore: cast_nullable_to_non_nullable
as String,privacyPolicyUrl: null == privacyPolicyUrl ? _self.privacyPolicyUrl : privacyPolicyUrl // ignore: cast_nullable_to_non_nullable
as String,personalDataUrl: null == personalDataUrl ? _self.personalDataUrl : personalDataUrl // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as ContactsModel,calculator: null == calculator ? _self.calculator : calculator // ignore: cast_nullable_to_non_nullable
as CalcModel,docs: null == docs ? _self.docs : docs // ignore: cast_nullable_to_non_nullable
as List<DocModel>,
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
$ContactsModelCopyWith<$Res> get contacts {
  
  return $ContactsModelCopyWith<$Res>(_self.contacts, (value) {
    return _then(_self.copyWith(contacts: value));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'cloaca_ver')  String name, @JsonKey(name: 'cloaca_build')  String build, @JsonKey(name: 'reg_phone_number')  String regPhoneNumber, @JsonKey(name: 'reg_sms_code')  String regSmsCode, @JsonKey(name: 'auth_phone_number')  String authPhoneNumber, @JsonKey(name: 'auth_sms_code')  String authSmsCode, @JsonKey(name: 'privacy_policy_url')  String privacyPolicyUrl, @JsonKey(name: 'personal_data_url')  String personalDataUrl, @JsonKey(name: 'user')  UserModel user, @JsonKey(name: 'contacts')  ContactsModel contacts, @JsonKey(name: 'calculator')  CalcModel calculator, @JsonKey(name: 'docs')  List<DocModel> docs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppInfoModel() when $default != null:
return $default(_that.name,_that.build,_that.regPhoneNumber,_that.regSmsCode,_that.authPhoneNumber,_that.authSmsCode,_that.privacyPolicyUrl,_that.personalDataUrl,_that.user,_that.contacts,_that.calculator,_that.docs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'cloaca_ver')  String name, @JsonKey(name: 'cloaca_build')  String build, @JsonKey(name: 'reg_phone_number')  String regPhoneNumber, @JsonKey(name: 'reg_sms_code')  String regSmsCode, @JsonKey(name: 'auth_phone_number')  String authPhoneNumber, @JsonKey(name: 'auth_sms_code')  String authSmsCode, @JsonKey(name: 'privacy_policy_url')  String privacyPolicyUrl, @JsonKey(name: 'personal_data_url')  String personalDataUrl, @JsonKey(name: 'user')  UserModel user, @JsonKey(name: 'contacts')  ContactsModel contacts, @JsonKey(name: 'calculator')  CalcModel calculator, @JsonKey(name: 'docs')  List<DocModel> docs)  $default,) {final _that = this;
switch (_that) {
case _AppInfoModel():
return $default(_that.name,_that.build,_that.regPhoneNumber,_that.regSmsCode,_that.authPhoneNumber,_that.authSmsCode,_that.privacyPolicyUrl,_that.personalDataUrl,_that.user,_that.contacts,_that.calculator,_that.docs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'cloaca_ver')  String name, @JsonKey(name: 'cloaca_build')  String build, @JsonKey(name: 'reg_phone_number')  String regPhoneNumber, @JsonKey(name: 'reg_sms_code')  String regSmsCode, @JsonKey(name: 'auth_phone_number')  String authPhoneNumber, @JsonKey(name: 'auth_sms_code')  String authSmsCode, @JsonKey(name: 'privacy_policy_url')  String privacyPolicyUrl, @JsonKey(name: 'personal_data_url')  String personalDataUrl, @JsonKey(name: 'user')  UserModel user, @JsonKey(name: 'contacts')  ContactsModel contacts, @JsonKey(name: 'calculator')  CalcModel calculator, @JsonKey(name: 'docs')  List<DocModel> docs)?  $default,) {final _that = this;
switch (_that) {
case _AppInfoModel() when $default != null:
return $default(_that.name,_that.build,_that.regPhoneNumber,_that.regSmsCode,_that.authPhoneNumber,_that.authSmsCode,_that.privacyPolicyUrl,_that.personalDataUrl,_that.user,_that.contacts,_that.calculator,_that.docs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppInfoModel implements AppInfoModel {
  const _AppInfoModel({@JsonKey(name: 'cloaca_ver') this.name = '', @JsonKey(name: 'cloaca_build') this.build = '', @JsonKey(name: 'reg_phone_number') this.regPhoneNumber = '', @JsonKey(name: 'reg_sms_code') this.regSmsCode = '', @JsonKey(name: 'auth_phone_number') this.authPhoneNumber = '', @JsonKey(name: 'auth_sms_code') this.authSmsCode = '', @JsonKey(name: 'privacy_policy_url') this.privacyPolicyUrl = '', @JsonKey(name: 'personal_data_url') this.personalDataUrl = '', @JsonKey(name: 'user') this.user = const UserModel(), @JsonKey(name: 'contacts') this.contacts = const ContactsModel(), @JsonKey(name: 'calculator') this.calculator = const CalcModel(), @JsonKey(name: 'docs') final  List<DocModel> docs = const []}): _docs = docs;
  factory _AppInfoModel.fromJson(Map<String, dynamic> json) => _$AppInfoModelFromJson(json);

@override@JsonKey(name: 'cloaca_ver') final  String name;
@override@JsonKey(name: 'cloaca_build') final  String build;
@override@JsonKey(name: 'reg_phone_number') final  String regPhoneNumber;
@override@JsonKey(name: 'reg_sms_code') final  String regSmsCode;
@override@JsonKey(name: 'auth_phone_number') final  String authPhoneNumber;
@override@JsonKey(name: 'auth_sms_code') final  String authSmsCode;
@override@JsonKey(name: 'privacy_policy_url') final  String privacyPolicyUrl;
@override@JsonKey(name: 'personal_data_url') final  String personalDataUrl;
@override@JsonKey(name: 'user') final  UserModel user;
@override@JsonKey(name: 'contacts') final  ContactsModel contacts;
@override@JsonKey(name: 'calculator') final  CalcModel calculator;
 final  List<DocModel> _docs;
@override@JsonKey(name: 'docs') List<DocModel> get docs {
  if (_docs is EqualUnmodifiableListView) return _docs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_docs);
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppInfoModel&&(identical(other.name, name) || other.name == name)&&(identical(other.build, build) || other.build == build)&&(identical(other.regPhoneNumber, regPhoneNumber) || other.regPhoneNumber == regPhoneNumber)&&(identical(other.regSmsCode, regSmsCode) || other.regSmsCode == regSmsCode)&&(identical(other.authPhoneNumber, authPhoneNumber) || other.authPhoneNumber == authPhoneNumber)&&(identical(other.authSmsCode, authSmsCode) || other.authSmsCode == authSmsCode)&&(identical(other.privacyPolicyUrl, privacyPolicyUrl) || other.privacyPolicyUrl == privacyPolicyUrl)&&(identical(other.personalDataUrl, personalDataUrl) || other.personalDataUrl == personalDataUrl)&&(identical(other.user, user) || other.user == user)&&(identical(other.contacts, contacts) || other.contacts == contacts)&&(identical(other.calculator, calculator) || other.calculator == calculator)&&const DeepCollectionEquality().equals(other._docs, _docs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,build,regPhoneNumber,regSmsCode,authPhoneNumber,authSmsCode,privacyPolicyUrl,personalDataUrl,user,contacts,calculator,const DeepCollectionEquality().hash(_docs));

@override
String toString() {
  return 'AppInfoModel(name: $name, build: $build, regPhoneNumber: $regPhoneNumber, regSmsCode: $regSmsCode, authPhoneNumber: $authPhoneNumber, authSmsCode: $authSmsCode, privacyPolicyUrl: $privacyPolicyUrl, personalDataUrl: $personalDataUrl, user: $user, contacts: $contacts, calculator: $calculator, docs: $docs)';
}


}

/// @nodoc
abstract mixin class _$AppInfoModelCopyWith<$Res> implements $AppInfoModelCopyWith<$Res> {
  factory _$AppInfoModelCopyWith(_AppInfoModel value, $Res Function(_AppInfoModel) _then) = __$AppInfoModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'cloaca_ver') String name,@JsonKey(name: 'cloaca_build') String build,@JsonKey(name: 'reg_phone_number') String regPhoneNumber,@JsonKey(name: 'reg_sms_code') String regSmsCode,@JsonKey(name: 'auth_phone_number') String authPhoneNumber,@JsonKey(name: 'auth_sms_code') String authSmsCode,@JsonKey(name: 'privacy_policy_url') String privacyPolicyUrl,@JsonKey(name: 'personal_data_url') String personalDataUrl,@JsonKey(name: 'user') UserModel user,@JsonKey(name: 'contacts') ContactsModel contacts,@JsonKey(name: 'calculator') CalcModel calculator,@JsonKey(name: 'docs') List<DocModel> docs
});


@override $UserModelCopyWith<$Res> get user;@override $ContactsModelCopyWith<$Res> get contacts;@override $CalcModelCopyWith<$Res> get calculator;

}
/// @nodoc
class __$AppInfoModelCopyWithImpl<$Res>
    implements _$AppInfoModelCopyWith<$Res> {
  __$AppInfoModelCopyWithImpl(this._self, this._then);

  final _AppInfoModel _self;
  final $Res Function(_AppInfoModel) _then;

/// Create a copy of AppInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? build = null,Object? regPhoneNumber = null,Object? regSmsCode = null,Object? authPhoneNumber = null,Object? authSmsCode = null,Object? privacyPolicyUrl = null,Object? personalDataUrl = null,Object? user = null,Object? contacts = null,Object? calculator = null,Object? docs = null,}) {
  return _then(_AppInfoModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,build: null == build ? _self.build : build // ignore: cast_nullable_to_non_nullable
as String,regPhoneNumber: null == regPhoneNumber ? _self.regPhoneNumber : regPhoneNumber // ignore: cast_nullable_to_non_nullable
as String,regSmsCode: null == regSmsCode ? _self.regSmsCode : regSmsCode // ignore: cast_nullable_to_non_nullable
as String,authPhoneNumber: null == authPhoneNumber ? _self.authPhoneNumber : authPhoneNumber // ignore: cast_nullable_to_non_nullable
as String,authSmsCode: null == authSmsCode ? _self.authSmsCode : authSmsCode // ignore: cast_nullable_to_non_nullable
as String,privacyPolicyUrl: null == privacyPolicyUrl ? _self.privacyPolicyUrl : privacyPolicyUrl // ignore: cast_nullable_to_non_nullable
as String,personalDataUrl: null == personalDataUrl ? _self.personalDataUrl : personalDataUrl // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as ContactsModel,calculator: null == calculator ? _self.calculator : calculator // ignore: cast_nullable_to_non_nullable
as CalcModel,docs: null == docs ? _self._docs : docs // ignore: cast_nullable_to_non_nullable
as List<DocModel>,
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
$ContactsModelCopyWith<$Res> get contacts {
  
  return $ContactsModelCopyWith<$Res>(_self.contacts, (value) {
    return _then(_self.copyWith(contacts: value));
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
