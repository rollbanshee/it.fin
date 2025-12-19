import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/features/data/models/order/order_model.dart';

import '../card/card_model.dart';
import '../settings/settings_model.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    @Default('') String phone,
    @JsonKey(name: 'fio') @Default('') String fio,
    @JsonKey(name: 'birth') @Default('') String birthDate,
    @JsonKey(name: 'order') OrderModel? order,
    @JsonKey(name: 'settings') @Default(SettingsModel()) SettingsModel settings,
    @JsonKey(name: 'cards') @Default([]) List<CardModel> cards,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
