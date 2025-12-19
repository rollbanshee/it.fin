// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => _OrderModel(
  amount: json['amount'] as String? ?? '',
  percents: json['percents'] as String? ?? '',
  psk: json['psk'] as String? ?? '',
  refundAmount: json['refund_amount'] as String? ?? '',
  orderNumber: json['order_number'] as String? ?? '',
  startDate: json['start_date'] as String? ?? '',
  endDate: json['end_date'] as String? ?? '',
  loanTermsAccepted: json['agreement'] as bool? ?? false,
);

Map<String, dynamic> _$OrderModelToJson(_OrderModel instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'percents': instance.percents,
      'psk': instance.psk,
      'refund_amount': instance.refundAmount,
      'order_number': instance.orderNumber,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'agreement': instance.loanTermsAccepted,
    };
