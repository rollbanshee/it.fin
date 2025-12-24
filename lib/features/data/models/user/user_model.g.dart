// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  phone: json['phone'] as String? ?? '',
  fio: json['fio'] as String? ?? '',
  birthDate: json['birth'] as String? ?? '',
  settings: json['settings'] == null
      ? const SettingsModel()
      : SettingsModel.fromJson(json['settings'] as Map<String, dynamic>),
  cards:
      (json['cards'] as List<dynamic>?)
          ?.map((e) => CardModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  order: json['order'] == null
      ? const OrderModel()
      : OrderModel.fromJson(json['order'] as Map<String, dynamic>),
  payments:
      (json['payments'] as List<dynamic>?)
          ?.map((e) => PaymentModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  isActiveLocal: json['isActiveLocal'] as bool? ?? false,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'fio': instance.fio,
      'birth': instance.birthDate,
      'settings': instance.settings,
      'cards': instance.cards,
      'order': instance.order,
      'payments': instance.payments,
    };
