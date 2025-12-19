part of 'home_cubit.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    UserModel? user,
    @Default(false) bool loading,
    @Default(false) bool logoutLoading,
    @Default('') String error,
    @Default(AppErrorType.unknown) AppErrorType errorType,
  }) = _HomeState;
}
