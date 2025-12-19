part of 'auth_steps_cubit.dart';

enum AuthEffect { startTimerAndGoSms, startTimerOnly, goToReg, loggedIn }

@freezed
abstract class AuthStepsState with _$AuthStepsState {
  const factory AuthStepsState({
    @Default(0) int currentPage,
    @Default(false) bool loading,
    @Default(false) bool resendLoading,
    @Default('') String phoneError,
    @Default('') String smsError,
    @Default('') String nameError,
    @Default(null) String? dateError,
    @Default('') String error,
    AuthEffect? effect,
  }) = _AuthStepsState;
}
