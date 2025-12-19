// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/models/payment/payment_model.dart';
import '../../../domain/repository/payments_repo.dart';

part 'payments_schedule_state.dart';
part 'payments_schedule_cubit.freezed.dart';

class PaymentsScheduleCubit extends Cubit<PaymentsScheduleState> {
  final PaymentsRepo _paymentsRepo;
  PaymentsScheduleCubit(this._paymentsRepo)
    : super(PaymentsScheduleState.initial()) {
    getPaymentSchedules();
  }

  Future<void> getPaymentSchedules() async {
    emit(PaymentsScheduleState.loading());
    await Future.delayed(Duration(seconds: 2));
    final result = await _paymentsRepo.getPayments();
    result.fold(
      (l) => emit(PaymentsScheduleState.error(l.message)),
      (r) => emit(PaymentsScheduleState.loaded(r)),
    );
  }
}
