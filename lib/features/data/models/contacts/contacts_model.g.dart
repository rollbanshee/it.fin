// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contacts_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContactsModel _$ContactsModelFromJson(Map<String, dynamic> json) =>
    _ContactsModel(
      companyName: json['company_name'] as String? ?? '',
      phoneNumber: json['phone_number'] as String? ?? '',
      minAge: json['min_age'] as String? ?? '',
      email: json['email'] as String? ?? '',
      inn: json['inn'] as String? ?? '',
      ogrn: json['ogrn'] as String? ?? '',
    );

Map<String, dynamic> _$ContactsModelToJson(_ContactsModel instance) =>
    <String, dynamic>{
      'company_name': instance.companyName,
      'phone_number': instance.phoneNumber,
      'min_age': instance.minAge,
      'email': instance.email,
      'inn': instance.inn,
      'ogrn': instance.ogrn,
    };
