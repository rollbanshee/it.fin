import 'package:freezed_annotation/freezed_annotation.dart';

part 'doc_model.freezed.dart';
part 'doc_model.g.dart';

@freezed
abstract class DocModel with _$DocModel {
  const factory DocModel({
    @JsonKey(name: 'title') @Default('') String title,
    @JsonKey(name: 'url') @Default('') String url,
  }) = _DocModel;

  factory DocModel.fromJson(Map<String, dynamic> json) =>
      _$DocModelFromJson(json);
}
