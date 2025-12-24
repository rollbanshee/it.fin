import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/features/data/models/calculator/calc_model.dart';
import 'package:it_fin_cloaca/features/data/models/doc/doc_model.dart';
import 'package:it_fin_cloaca/features/data/models/user/user_model.dart';

import '../contacts/contacts_model.dart';

part 'app_info_model.freezed.dart';
part 'app_info_model.g.dart';

@freezed
abstract class AppInfoModel with _$AppInfoModel {
  const factory AppInfoModel({
    @JsonKey(name: 'cloaca_ver') @Default('') String name,
    @JsonKey(name: 'cloaca_build') @Default('') String build,
    @JsonKey(name: 'reg_phone_number') @Default('') String regPhoneNumber,
    @JsonKey(name: 'reg_sms_code') @Default('') String regSmsCode,
    @JsonKey(name: 'auth_phone_number') @Default('') String authPhoneNumber,
    @JsonKey(name: 'auth_sms_code') @Default('') String authSmsCode,
    @JsonKey(name: 'privacy_policy_url') @Default('') String privacyPolicyUrl,
    @JsonKey(name: 'personal_data_url') @Default('') String personalDataUrl,
    @JsonKey(name: 'user') @Default(UserModel()) UserModel user,
    @JsonKey(name: 'contacts') @Default(ContactsModel()) ContactsModel contacts,
    @JsonKey(name: 'calculator') @Default(CalcModel()) CalcModel calculator,
    @JsonKey(name: 'docs') @Default([]) List<DocModel> docs,
  }) = _AppInfoModel;
  factory AppInfoModel.fromJson(Map<String, dynamic> json) =>
      _$AppInfoModelFromJson(json);
}
