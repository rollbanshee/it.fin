// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  phone: json['phone'] as String? ?? '',
  name: json['name'] as String? ?? '',
  birthDate: json['birth_date'] as String? ?? '00.00.0000',
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'name': instance.name,
      'birth_date': instance.birthDate,
    };
