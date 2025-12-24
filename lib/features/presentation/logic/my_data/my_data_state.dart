part of 'my_data_cubit.dart';

@freezed
abstract class MyDataState with _$MyDataState {
  const factory MyDataState({
    required UserModel user,
    @Default(false) bool isSaveCardButtonEnabled,
    @Default(false) bool saveCardLoading,
    AppException? saveCardError,
  }) = _MyDataState;
}
