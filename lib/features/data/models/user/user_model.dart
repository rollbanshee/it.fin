import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/features/data/models/order/order_model.dart';
import 'package:it_fin_cloaca/features/data/models/payment/payment_model.dart';

import '../card/card_model.dart';
import '../settings/settings_model.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    @JsonKey(includeToJson: false) @Default('') String phone,
    @JsonKey(name: 'fio') @Default('') String fio,
    @JsonKey(name: 'birth') @Default('') String birthDate,
    @JsonKey(name: 'settings') @Default(SettingsModel()) SettingsModel settings,
    @JsonKey(name: 'cards') @Default([]) List<CardModel> cards,
    @JsonKey(name: 'order') @Default(OrderModel()) OrderModel order,
    @JsonKey(name: 'payments') @Default([]) List<PaymentModel> payments,
    @JsonKey(includeToJson: false) @Default(false) bool isActiveLocal,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  static UserModel fromLocalJson(Map<String, dynamic> json) {
    final user = UserModel.fromJson(json);
    return user.copyWith(
      phone: json['phone'] ?? '',
      isActiveLocal: json['isActiveLocal'] ?? false,
    );
  }
}

extension UserModelLocalJson on UserModel {
  Map<String, dynamic> toLocalJson() {
    final json = toJson();
    json['phone'] = phone;
    json['isActiveLocal'] = isActiveLocal;
    return json;
  }
}
