// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calc_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CalcModel _$CalcModelFromJson(Map<String, dynamic> json) => _CalcModel(
  minSum: (json['min_sum'] as num?)?.toInt() ?? 10000,
  maxSum: (json['max_sum'] as num?)?.toInt() ?? 100000,
  minPeriod: (json['min_period'] as num?)?.toInt() ?? 61,
  maxPeriod: (json['max_period'] as num?)?.toInt() ?? 365,
  psk: (json['psk'] as num?)?.toInt() ?? 24,
);

Map<String, dynamic> _$CalcModelToJson(_CalcModel instance) =>
    <String, dynamic>{
      'min_sum': instance.minSum,
      'max_sum': instance.maxSum,
      'min_period': instance.minPeriod,
      'max_period': instance.maxPeriod,
      'psk': instance.psk,
    };
