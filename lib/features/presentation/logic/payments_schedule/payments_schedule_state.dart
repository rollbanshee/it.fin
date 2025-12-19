part of 'payments_schedule_cubit.dart';

@freezed
class PaymentsScheduleState with _$PaymentsScheduleState {
  const factory PaymentsScheduleState.initial() = Initial;
  const factory PaymentsScheduleState.error(String error) = Error;
  const factory PaymentsScheduleState.loading() = Loading;
  const factory PaymentsScheduleState.loaded(List<PaymentModel> docs) = Loaded;
}
