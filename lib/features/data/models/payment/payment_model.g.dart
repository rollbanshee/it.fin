// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentScheduleModel _$PaymentScheduleModelFromJson(
  Map<String, dynamic> json,
) => _PaymentScheduleModel(
  title: json['date'] as String? ?? '',
  amount: json['amount'] as String? ?? '',
);

Map<String, dynamic> _$PaymentScheduleModelToJson(
  _PaymentScheduleModel instance,
) => <String, dynamic>{'date': instance.title, 'amount': instance.amount};
