// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/features/data/datasources/local/onboarding_local_data_source.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';

import '../../../../core/theme/app_assets.dart';

part 'onboarding_cubit.freezed.dart';
part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final AppInfoRepo _appInfoRepo;
  final OnboardingLocalDataSource _onboardingLocalDataSource;
  final PageController imgController = PageController();
  final PageController textController = PageController();
  late final List<Map<String, String>> pages;
  bool get isLast => state.currentPage == pages.length - 1;
  OnboardingCubit(this._onboardingLocalDataSource, this._appInfoRepo)
    : super(OnboardingState()) {
    final calc = _appInfoRepo.cached?.calculator;

    final minAmount = calc?.minSum.toString() ?? '';
    final maxTerm = calc?.maxPeriod.toString() ?? '';

    pages = [
      {'image': AppAssets.manLooksToPhone, 'text': 'Добро\nпожаловать!'},
      {
        'image': AppAssets.manLooksToCard,
        'text': 'от $minAmount ₽\nдо $maxTerm дней!',
      },
      {'image': AppAssets.manShowCard, 'text': 'Надежное\nприложение'},
    ];
  }

  Future<void> nextPage() async {
    if (isLast) {
      await _onboardingLocalDataSource.setShown(true);
      emit(state.copyWith(finished: true));
      return;
    }
    await Future.wait([
      imgController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.linear,
      ),
      textController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.linear,
      ),
    ]);
  }

  void setPage(int page) => emit(state.copyWith(currentPage: page));

  @override
  Future<void> close() {
    imgController.dispose();
    textController.dispose();
    return super.close();
  }
}
