// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/core/customs/global_message.dart';
import 'package:it_fin_cloaca/features/data/models/calculator/calc_model.dart';

import '../../../domain/repository/app_info_repo.dart';
import '../../../domain/repository/loan_terms_repo.dart';

part 'loan_terms_state.dart';
part 'loan_terms_cubit.freezed.dart';

class LoanTermsCubit extends Cubit<LoanTermsState> {
  final LoanTermsRepo _loanTermsRepo;
  final AppInfoRepo _appInfoRepo;

  LoanTermsCubit(this._loanTermsRepo, this._appInfoRepo)
    : super(const LoanTermsState()) {
    _init();
  }

  late final CalcModel calc;

  Future<void> _init() async {
    calc = _appInfoRepo.cached?.calculator ?? CalcModel();
    final accepted = await _loanTermsRepo.isLoanTermsAccepted();
    emit(state.copyWith(accepted: accepted, checkbox: accepted));
  }

  void toggleCheckbox() {
    if (state.accepted) return;
    emit(state.copyWith(checkbox: !state.checkbox));
  }

  Future<void> saveLoanTermsAccepted() async {
    if (!state.checkbox) {
      GlobalMessage.error('Необходимо принять условия займа');
      return;
    }

    emit(state.copyWith(isLoading: true, error: ''));

    final result = await _loanTermsRepo.setLoanTermsAccepted();

    result.fold(
      (e) {
        emit(state.copyWith(isLoading: false, error: e.message));
      },
      (_) {
        emit(state.copyWith(accepted: true, checkbox: true, isLoading: false));
      },
    );
  }
}
