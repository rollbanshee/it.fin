// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppInfoModel _$AppInfoModelFromJson(Map<String, dynamic> json) =>
    _AppInfoModel(
      name: json['cloaca_ver'] as String? ?? '',
      build: json['cloaca_build'] as String? ?? '',
      regPhoneNumber: json['reg_phone_number'] as String? ?? '',
      regSmsCode: json['reg_sms_code'] as String? ?? '',
      authPhoneNumber: json['auth_phone_number'] as String? ?? '',
      authSmsCode: json['auth_sms_code'] as String? ?? '',
      privacyPolicyUrl: json['privacy_policy_url'] as String? ?? '',
      personalDataUrl: json['personal_data_url'] as String? ?? '',
      user: json['user'] == null
          ? const UserModel()
          : UserModel.fromJson(json['user'] as Map<String, dynamic>),
      contacts: json['contacts'] == null
          ? const ContactsModel()
          : ContactsModel.fromJson(json['contacts'] as Map<String, dynamic>),
      calculator: json['calculator'] == null
          ? const CalcModel()
          : CalcModel.fromJson(json['calculator'] as Map<String, dynamic>),
      docs:
          (json['docs'] as List<dynamic>?)
              ?.map((e) => DocModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$AppInfoModelToJson(_AppInfoModel instance) =>
    <String, dynamic>{
      'cloaca_ver': instance.name,
      'cloaca_build': instance.build,
      'reg_phone_number': instance.regPhoneNumber,
      'reg_sms_code': instance.regSmsCode,
      'auth_phone_number': instance.authPhoneNumber,
      'auth_sms_code': instance.authSmsCode,
      'privacy_policy_url': instance.privacyPolicyUrl,
      'personal_data_url': instance.personalDataUrl,
      'user': instance.user,
      'contacts': instance.contacts,
      'calculator': instance.calculator,
      'docs': instance.docs,
    };
