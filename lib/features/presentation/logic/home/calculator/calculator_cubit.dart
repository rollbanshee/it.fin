// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/core/utils/app_constants.dart';

part 'calculator_state.dart';
part 'calculator_cubit.freezed.dart';

class CalculatorCubit extends Cubit<CalculatorState> {
  CalculatorCubit() : super(const CalculatorState()) {
    _recalculate();
  }

  void onAmountChanged(double amount) {
    emit(_calculate(amount: amount, term: state.term));
  }

  void onTermChanged(double term) {
    emit(_calculate(amount: state.amount, term: term));
  }

  void _recalculate() {
    emit(_calculate(amount: state.amount, term: state.term));
  }

  CalculatorState _calculate({required double amount, required double term}) {
    final days = term.round();

    const double dailyRate = 0.005;

    final refundAmount = amount + (amount * dailyRate * days);

    final deadline = AppConstants.addDaysFromTodayFormatted(days);

    return state.copyWith(
      amount: amount,
      term: term,
      refundAmount: refundAmount.round(),
      deadline: deadline,
    );
  }
}
