// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardModel _$CardModelFromJson(Map<String, dynamic> json) => _CardModel(
  number: json['number'] as String? ?? '',
  endDate: json['end_date'] as String? ?? '',
  cvv: json['CVV'] as String? ?? '',
);

Map<String, dynamic> _$CardModelToJson(_CardModel instance) =>
    <String, dynamic>{
      'number': instance.number,
      'end_date': instance.endDate,
      'CVV': instance.cvv,
    };
