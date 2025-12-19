// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppInfoModel _$AppInfoModelFromJson(Map<String, dynamic> json) =>
    _AppInfoModel(
      name: json['cloaca_ver'] as String? ?? '',
      build: json['cloaca_build'] as String? ?? '',
      minPercent: (json['min_percent'] as num?)?.toInt() ?? 0,
      maxPercent: (json['max_percent'] as num?)?.toInt() ?? 30,
      minPeriod: (json['min_period'] as num?)?.toInt() ?? 61,
      maxPeriod: (json['max_period'] as num?)?.toInt() ?? 365,
      regPhoneNumber: json['reg_phone_number'] as String? ?? '',
      regSmsCode: json['reg_sms_code'] as String? ?? '',
      authPhoneNumber: json['auth_phone_number'] as String? ?? '',
      authSmsCode: json['auth_sms_code'] as String? ?? '',
      user: json['me'] == null
          ? const UserModel()
          : UserModel.fromJson(json['me'] as Map<String, dynamic>),
      order: json['order'] == null
          ? const OrderModel()
          : OrderModel.fromJson(json['order'] as Map<String, dynamic>),
      calculator: json['calculator'] == null
          ? const CalcModel()
          : CalcModel.fromJson(json['calculator'] as Map<String, dynamic>),
      docs:
          (json['docs'] as List<dynamic>?)
              ?.map((e) => DocModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      payments:
          (json['payments'] as List<dynamic>?)
              ?.map((e) => PaymentModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$AppInfoModelToJson(_AppInfoModel instance) =>
    <String, dynamic>{
      'cloaca_ver': instance.name,
      'cloaca_build': instance.build,
      'min_percent': instance.minPercent,
      'max_percent': instance.maxPercent,
      'min_period': instance.minPeriod,
      'max_period': instance.maxPeriod,
      'reg_phone_number': instance.regPhoneNumber,
      'reg_sms_code': instance.regSmsCode,
      'auth_phone_number': instance.authPhoneNumber,
      'auth_sms_code': instance.authSmsCode,
      'me': instance.user,
      'order': instance.order,
      'calculator': instance.calculator,
      'docs': instance.docs,
      'payments': instance.payments,
    };
