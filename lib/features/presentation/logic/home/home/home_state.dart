part of 'home_cubit.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(UserModel()) UserModel user,
    @Default(false) bool loading,
    @Default(false) bool logoutLoading,
    @Default(false) bool deleteProfileLoading,
    @Default(false) bool logOut,
    AppException? error,
  }) = _HomeState;
}
