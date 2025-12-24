// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/core/customs/global_message.dart';
import 'package:it_fin_cloaca/core/utils/app_constants.dart';
import 'package:it_fin_cloaca/features/data/models/calculator/calc_model.dart';
import 'package:it_fin_cloaca/features/data/models/user/user_model.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';
import 'package:it_fin_cloaca/features/domain/repository/home_repo.dart';

part 'calculator_state.dart';
part 'calculator_cubit.freezed.dart';

class CalculatorCubit extends Cubit<CalculatorState> {
  final HomeRepo _homeRepo;
  final AppInfoRepo _appInfoRepo;
  CalculatorCubit(this._appInfoRepo, this._homeRepo)
    : super(const CalculatorState()) {
    _recalculate();
  }

  Future<void> getMoney() async {
    emit(state.copyWith(isLoading: true));
    final result = await _homeRepo.getMoney(
      state.amount,
      state.refundAmount,
      state.deadline,
    );
    result.fold(
      (e) {
        GlobalMessage.error(e.message);
        emit(state.copyWith(error: e.message, isLoading: false));
      },
      (user) {
        emit(state.copyWith(user: user, isLoading: false));
      },
    );
  }

  void onAmountChanged(double amount) {
    emit(_calculate(amount: amount, term: state.term));
  }

  void onTermChanged(double term) {
    emit(_calculate(amount: state.amount, term: term));
  }

  void _recalculate() {
    final calc = _appInfoRepo.cached?.calculator ?? CalcModel();
    emit(
      _calculate(
        amount: calc.minSum.toDouble(),
        term: calc.minPeriod.toDouble(),
      ).copyWith(calc: calc),
    );
  }

  CalculatorState _calculate({required double amount, required double term}) {
    final days = term.round();
    final psk = state.calc.psk;

    final double dailyRate = psk / 100 / 365;

    final refundAmount = amount * (1 + dailyRate * days);

    final deadline = AppConstants.addDaysFromToday(days);

    return state.copyWith(
      amount: amount,
      term: term,
      refundAmount: refundAmount.round(),
      deadline: deadline,
    );
  }
}
