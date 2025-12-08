part of 'auth_cubit.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({@Default(false) bool isLoading}) = _AuthState;
}
