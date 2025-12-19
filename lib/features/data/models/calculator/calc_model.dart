import 'package:freezed_annotation/freezed_annotation.dart';

part 'calc_model.freezed.dart';
part 'calc_model.g.dart';

@freezed
abstract class CalcModel with _$CalcModel {
  const factory CalcModel({
    @JsonKey(name: 'min_sum') @Default(10000) int minSum,
    @JsonKey(name: 'max_sum') @Default(100000) int maxSum,
    @JsonKey(name: 'min_period') @Default(61) int minPeriod,
    @JsonKey(name: 'max_period') @Default(365) int maxPeriod,
    @JsonKey(name: 'psk') @Default(24) int psk,
  }) = _CalcModel;

  factory CalcModel.fromJson(Map<String, dynamic> json) =>
      _$CalcModelFromJson(json);
}
