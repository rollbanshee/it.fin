part of 'documents_cubit.dart';

@freezed
class DocumentsState with _$DocumentsState {
  const factory DocumentsState.initial() = Initial;
  const factory DocumentsState.error(String error) = Error;
  const factory DocumentsState.loading() = Loading;
  const factory DocumentsState.loaded(List<DocModel> docs) = Loaded;
}
