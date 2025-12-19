import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
abstract class OrderModel with _$OrderModel {
  const factory OrderModel({
    @JsonKey(name: 'amount') @Default('') String amount,
    @JsonKey(name: 'percents') @Default('') String percents,
    @JsonKey(name: 'psk') @Default('') String psk,
    @JsonKey(name: 'refund_amount') @Default('') String refundAmount,
    @JsonKey(name: 'order_number') @Default('') String orderNumber,
    @JsonKey(name: 'start_date') @Default('') String startDate,
    @JsonKey(name: 'end_date') @Default('') String endDate,
    @JsonKey(name: 'agreement') @Default(false) bool loanTermsAccepted,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);
}
