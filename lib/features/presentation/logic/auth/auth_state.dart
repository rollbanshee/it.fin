part of 'auth_cubit.dart';

enum AuthEffect { startTimerAndGoSms, startTimerOnly, goToReg, loggedIn }

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(0) int currentPage,
    @Default(false) bool loading,
    @Default(false) bool resendLoading,
    @Default('') String phoneError,
    @Default('') String smsError,
    @Default('') String nameError,
    @Default(null) String? dateError,
    AuthEffect? effect,
  }) = _AuthState;
}
