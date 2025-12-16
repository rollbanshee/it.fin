part of 'app_service_cubit.dart';

@freezed
abstract class UserManageState with _$UserManageState {
  const factory UserManageState({@Default(false) bool logoutLoading}) =
      _UserManageState;
}
