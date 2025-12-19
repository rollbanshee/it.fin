// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/core/utils/app_validations.dart';
import 'package:it_fin_cloaca/features/domain/repository/auth_repo.dart';

import '../../../../core/utils/app_text_input_formatter.dart';

part 'auth_steps_state.dart';
part 'auth_steps_cubit.freezed.dart';

class AuthStepsCubit extends Cubit<AuthStepsState> {
  AuthStepsCubit(this._authRepository) : super(AuthStepsState());
  final AuthRepo _authRepository;

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController smsController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController dateController = TextEditingController();

  final PageController pageController = PageController();

  String get _phone =>
      AppTextInputFormatter.getUnmaskedNumber(phoneController.text);

  Future<void> sendCode() async {
    emit(state.copyWith(loading: true));
    await Future.delayed(Duration(seconds: 1));
    await _authRepository
        .sendSmsCode(_phone)
        .then(
          (result) => result.fold(
            (l) => emit(state.copyWith(loading: false, error: l.message)),
            (r) => emit(
              state.copyWith(
                loading: false,
                effect: AuthEffect.startTimerAndGoSms,
              ),
            ),
          ),
        );

    _clearEffect();
  }

  Future<void> resendCode() async {
    emit(state.copyWith(resendLoading: true));
    await Future.delayed(Duration(seconds: 1));
    await _authRepository
        .sendSmsCode(_phone)
        .then(
          (result) => result.fold(
            (l) => emit(state.copyWith(resendLoading: false, error: l.message)),
            (r) => emit(
              state.copyWith(
                resendLoading: false,
                effect: AuthEffect.startTimerOnly,
              ),
            ),
          ),
        );

    _clearEffect();
  }

  Future<void> loginOrReg() async {
    if (smsController.text.length != 4) return;
    emit(state.copyWith(loading: true));
    await Future.delayed(Duration(seconds: 1));
    await _authRepository
        .verifySmsCode(_phone, smsController.text)
        .then(
          (result) => result.fold(
            (l) => emit(state.copyWith(loading: false, error: l.message)),
            (isRegistered) {
              if (isRegistered) {
                emit(
                  state.copyWith(loading: false, effect: AuthEffect.loggedIn),
                );
              } else {
                emit(
                  state.copyWith(loading: false, effect: AuthEffect.goToReg),
                );
              }
            },
          ),
        );

    _clearEffect();
  }

  Future<void> reg() async {
    emit(state.copyWith(loading: true));
    await Future.delayed(Duration(seconds: 1));
    await _authRepository
        .registerUser(_phone, nameController.text, dateController.text)
        .then(
          (result) => result.fold(
            (l) => emit(state.copyWith(loading: false, error: l.message)),
            (r) => emit(
              state.copyWith(loading: false, effect: AuthEffect.loggedIn),
            ),
          ),
        );
  }

  Future<void> goToPage(int index) async {
    if (state.currentPage == index) return;
    if (index == 0) {
      phoneController.clear();
      smsController.clear();
      emit(state.copyWith(currentPage: index, phoneError: '', smsError: ''));
    } else {
      emit(state.copyWith(currentPage: index));
    }
    await pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.linear,
    );
  }

  void onPressed() {
    switch (state.currentPage) {
      case 0:
        sendCode();
      case 1:
        loginOrReg();
      case 2:
        reg();
    }
  }

  void nameValidation(String v) {
    final nameError = AppValidations.emptyValidator(v);
    emit(state.copyWith(nameError: nameError));
  }

  void dateValidation(String v) {
    final dateError = AppValidations.validateBirthDate(v);
    emit(state.copyWith(dateError: dateError));
  }

  void smsValidation(String v) {
    final String smsError = AppValidations.lengthValidator(v, 4);
    emit(state.copyWith(smsError: smsError));
    loginOrReg();
  }

  void phoneValidation(String v) {
    final String phoneError = AppValidations.lengthValidator(v, 11);
    emit(state.copyWith(phoneError: phoneError));
  }

  bool checkDisabled() {
    switch (state.currentPage) {
      case 0:
        return AppValidations.lengthValidator(
          phoneController.text,
          11,
        ).isNotEmpty;
      case 1:
        return AppValidations.lengthValidator(smsController.text, 4).isNotEmpty;
      case 2:
        final nameError = AppValidations.emptyValidator(nameController.text);
        final dateError = AppValidations.validateBirthDate(dateController.text);
        return nameError.isNotEmpty || dateError != null;
      default:
        return true;
    }
  }

  void _clearEffect() {
    emit(state.copyWith(effect: null, error: ''));
  }

  @override
  Future<void> close() {
    phoneController.dispose();
    smsController.dispose();
    nameController.dispose();
    dateController.dispose();
    pageController.dispose();
    return super.close();
  }
}
