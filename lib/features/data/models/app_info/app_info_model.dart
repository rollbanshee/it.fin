import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/features/data/models/calculator/calc_model.dart';
import 'package:it_fin_cloaca/features/data/models/doc/doc_model.dart';
import 'package:it_fin_cloaca/features/data/models/order/order_model.dart';
import 'package:it_fin_cloaca/features/data/models/payment/payment_model.dart';
import 'package:it_fin_cloaca/features/data/models/user/user_model.dart';

part 'app_info_model.freezed.dart';
part 'app_info_model.g.dart';

@freezed
abstract class AppInfoModel with _$AppInfoModel {
  const factory AppInfoModel({
    @JsonKey(name: 'cloaca_ver') @Default('') String name,
    @JsonKey(name: 'cloaca_build') @Default('') String build,
    @JsonKey(name: 'min_percent') @Default(0) int minPercent,
    @JsonKey(name: 'max_percent') @Default(30) int maxPercent,
    @JsonKey(name: 'min_period') @Default(61) int minPeriod,
    @JsonKey(name: 'max_period') @Default(365) int maxPeriod,
    @JsonKey(name: 'reg_phone_number') @Default('') String regPhoneNumber,
    @JsonKey(name: 'reg_sms_code') @Default('') String regSmsCode,
    @JsonKey(name: 'auth_phone_number') @Default('') String authPhoneNumber,
    @JsonKey(name: 'auth_sms_code') @Default('') String authSmsCode,
    @JsonKey(name: 'me') @Default(UserModel()) UserModel user,
    @JsonKey(name: 'order') @Default(OrderModel()) OrderModel order,
    @JsonKey(name: 'calculator') @Default(CalcModel()) CalcModel calculator,
    @JsonKey(name: 'docs') @Default([]) List<DocModel> docs,
    @JsonKey(name: 'payments') @Default([]) List<PaymentModel> payments,
  }) = _AppInfoModel;
  factory AppInfoModel.fromJson(Map<String, dynamic> json) =>
      _$AppInfoModelFromJson(json);
}
