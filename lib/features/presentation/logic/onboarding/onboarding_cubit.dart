// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/features/data/datasources/local/onboarding_local_data_source.dart';

import '../../../../core/theme/app_assets.dart';

part 'onboarding_cubit.freezed.dart';
part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._onboardingLocalDataSource) : super(OnboardingState());
  final OnboardingLocalDataSource _onboardingLocalDataSource;

  final PageController imgController = PageController();
  final PageController textController = PageController();

  static const List<Map<String, String>> pages = [
    {'image': AppAssets.manLooksToPhone, 'text': 'Добро\nпожаловать!'},
    {'image': AppAssets.manLooksToCard, 'text': 'от 1000 ₽\nдо 100 дней!'},
    {'image': AppAssets.manShowCard, 'text': 'Надежное\nприложение'},
  ];

  bool get isLast => state.currentPage == pages.length - 1;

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
