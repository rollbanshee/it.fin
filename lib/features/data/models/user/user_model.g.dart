// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  phone: json['phone'] as String? ?? '',
  fio: json['fio'] as String? ?? '',
  birthDate: json['birth'] as String? ?? '',
  order: json['order'] == null
      ? null
      : OrderModel.fromJson(json['order'] as Map<String, dynamic>),
  settings: json['settings'] == null
      ? const SettingsModel()
      : SettingsModel.fromJson(json['settings'] as Map<String, dynamic>),
  cards:
      (json['cards'] as List<dynamic>?)
          ?.map((e) => CardModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'fio': instance.fio,
      'birth': instance.birthDate,
      'order': instance.order,
      'settings': instance.settings,
      'cards': instance.cards,
    };
