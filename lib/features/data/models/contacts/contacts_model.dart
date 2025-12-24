import 'package:freezed_annotation/freezed_annotation.dart';

part 'contacts_model.freezed.dart';
part 'contacts_model.g.dart';

@freezed
abstract class ContactsModel with _$ContactsModel {
  const factory ContactsModel({
    @JsonKey(name: 'company_name') @Default('') String companyName,
    @JsonKey(name: 'phone_number') @Default('') String phoneNumber,
    @JsonKey(name: 'min_age') @Default('') String minAge,
    @JsonKey(name: 'email') @Default('') String email,
    @JsonKey(name: 'inn') @Default('') String inn,
    @JsonKey(name: 'ogrn') @Default('') String ogrn,
  }) = _ContactsModel;

  factory ContactsModel.fromJson(Map<String, dynamic> json) =>
      _$ContactsModelFromJson(json);
}
