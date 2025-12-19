import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_model.freezed.dart';
part 'card_model.g.dart';

@freezed
abstract class CardModel with _$CardModel {
  const factory CardModel({
    @Default('') String phone,
    @JsonKey(name: 'number') @Default('') String number,
    @JsonKey(name: 'end_date') @Default('') String endDate,
    @JsonKey(name: 'CVV') @Default('') String cvv,
  }) = _CardModel;

  factory CardModel.fromJson(Map<String, dynamic> json) =>
      _$CardModelFromJson(json);
}
