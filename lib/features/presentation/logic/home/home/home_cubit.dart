import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/core/customs/global_message.dart';
import 'package:it_fin_cloaca/core/error/exception.dart';
import 'package:it_fin_cloaca/features/domain/repository/home_repo.dart';

import '../../../../../core/router/go_router.dart';
import '../../../../data/models/user/user_model.dart';

part 'home_state.dart';
part 'home_cubit.freezed.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo _homeRepo;
  HomeCubit(this._homeRepo) : super(HomeState()) {
    getUser();
  }

  Future<void> getUser() async {
    emit(state.copyWith(loading: true));
    final result = await _homeRepo.getUser();
    result.fold(
      (l) => emit(
        state.copyWith(error: l.message, errorType: l.type, loading: false),
      ),
      (user) => emit(state.copyWith(user: user, loading: false)),
    );
  }

  Future<void> refreshUser() async {
    final result = await _homeRepo.getUser();
    result.fold((l) async {
      emit(state.copyWith(error: l.message, errorType: l.type));
    }, (user) => emit(state.copyWith(user: user)));
  }

  Future<void> logOut() async {
    if (state.logoutLoading) return;
    emit(state.copyWith(logoutLoading: true));
    final result = await _homeRepo.logOut();
    result.fold(
      (l) {
        GlobalMessage.error(l.message);
      },
      (r) async {
        GlobalMessage.success('Вы успешно вышли из аккаунта');
        router.refresh();
      },
    );
    emit(state.copyWith(logoutLoading: false));
  }
}
