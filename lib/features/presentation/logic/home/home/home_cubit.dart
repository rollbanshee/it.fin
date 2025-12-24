import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/core/customs/global_message.dart';
import 'package:it_fin_cloaca/features/data/models/app_info/app_info_model.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';
import 'package:it_fin_cloaca/features/domain/repository/home_repo.dart';

import '../../../../../core/error/app_exception.dart';
import '../../../../data/models/user/user_model.dart';

part 'home_state.dart';
part 'home_cubit.freezed.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo _homeRepo;
  final AppInfoRepo _appInfoRepo;
  HomeCubit(this._homeRepo, this._appInfoRepo) : super(HomeState()) {
    appInfo = _appInfoRepo.cached ?? AppInfoModel();
    getUser();
  }

  late AppInfoModel appInfo;

  Future<void> getUser() async {
    emit(state.copyWith(loading: true));
    final result = await _homeRepo.getUser();
    result.fold(
      (error) => emit(state.copyWith(error: error, loading: false)),
      (user) => emit(state.copyWith(user: user, loading: false)),
    );
  }

  Future<void> refreshUser({UserModel? user}) async {
    if (user != null) {
      return emit(state.copyWith(user: user));
    }
    final result = await _homeRepo.getUser();
    result.fold((error) async {
      emit(state.copyWith(error: error));
    }, (user) => emit(state.copyWith(user: user)));
  }

  Future<void> logOut() async {
    if (state.logoutLoading) return;
    emit(state.copyWith(logoutLoading: true));
    final result = await _homeRepo.logOut();
    result.fold(
      (l) {
        GlobalMessage.error(l.message);
        emit(state.copyWith(logoutLoading: false));
      },
      (r) {
        GlobalMessage.success('Вы успешно вышли из аккаунта');
        emit(state.copyWith(logoutLoading: false, logOut: true));
      },
    );
  }

  Future<void> deleteProfile() async {
    if (state.deleteProfileLoading) return;
    emit(state.copyWith(deleteProfileLoading: true));
    final result = await _homeRepo.deleteProfile();
    result.fold(
      (l) {
        GlobalMessage.error(l.message);
        emit(state.copyWith(deleteProfileLoading: false));
      },
      (r) {
        GlobalMessage.success('Вы успешно удалили свой профиль');
        emit(state.copyWith(deleteProfileLoading: false, logOut: true));
      },
    );
  }
}
