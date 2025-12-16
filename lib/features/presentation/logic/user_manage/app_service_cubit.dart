// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/features/domain/repository/auth_repo.dart';

import '../../../../core/router/go_router.dart';

part 'app_service_state.dart';
part 'app_service_cubit.freezed.dart';

class UserManageCubit extends Cubit<UserManageState> {
  final AuthRepository _authRepository;
  UserManageCubit(this._authRepository) : super(UserManageState());

  Future<void> logOut() async {
    if (state.logoutLoading) return;
    emit(state.copyWith(logoutLoading: true));
    await _authRepository.clearUser();
    router.refresh();
    emit(state.copyWith(logoutLoading: false));
  }
}
