// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/core/error/exception.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';

part 'splash_state.dart';
part 'splash_cubit.freezed.dart';

class SplashCubit extends Cubit<SplashState> {
  final AppInfoRepo _appInfoRepo;
  SplashCubit(this._appInfoRepo) : super(SplashState.initial()) {
    loadAppInfo();
  }

  Future<void> loadAppInfo() async {
    emit(SplashState.loading());
    final result = await _appInfoRepo.getAppInfo();
    result.fold(
      (e) => emit(SplashState.error(e)),
      (data) => emit(SplashState.ready()),
    );
  }
}
