// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/core/error/app_exception.dart';
import 'package:it_fin_cloaca/core/utils/app_text_input_formatter.dart';
import 'package:it_fin_cloaca/features/data/models/user/user_model.dart';
import 'package:it_fin_cloaca/features/domain/repository/home_repo.dart';
import 'package:pinput/pinput.dart';

part 'my_data_state.dart';
part 'my_data_cubit.freezed.dart';

class MyDataCubit extends Cubit<MyDataState> {
  final HomeRepo _homeRepo;
  MyDataCubit(UserModel? user, this._homeRepo)
    : super(MyDataState(user: user ?? UserModel())) {
    cardNumberController.addListener(() => setButtonEnabled());
    cardDateController.addListener(() => setButtonEnabled());
    cardCVCController.addListener(() => setButtonEnabled());
  }

  void setButtonEnabled() {
    emit(
      state.copyWith(
        isSaveCardButtonEnabled:
            cardNumberController.length == 19 &&
            cardDateController.length == 5 &&
            cardCVCController.length == 3,
      ),
    );
  }

  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController cardDateController = TextEditingController();
  final TextEditingController cardCVCController = TextEditingController();

  Future<void> addCard() async {
    emit(state.copyWith(saveCardLoading: true));
    final result = await _homeRepo.addCard(
      AppTextInputFormatter.cardNumberFormatter.unmaskText(
        cardNumberController.text,
      ),
      cardDateController.text,
      cardCVCController.text,
    );
    result.fold(
      (error) =>
          emit(state.copyWith(saveCardLoading: false, saveCardError: error)),
      (user) => emit(state.copyWith(saveCardLoading: false, user: user)),
    );
  }

  void clearAddCardForm() {
    cardNumberController.clear();
    cardDateController.clear();
    cardCVCController.clear();

    emit(state.copyWith(isSaveCardButtonEnabled: false, saveCardError: null));
  }

  @override
  Future<void> close() {
    cardNumberController.dispose();
    cardDateController.dispose();
    cardCVCController.dispose();
    return super.close();
  }
}
