part of 'calculator_cubit.dart';

@freezed
abstract class CalculatorState with _$CalculatorState {
  const factory CalculatorState({
    @Default(10000) double amount,
    @Default(10) double term,
    @Default(0) int refundAmount,
    @Default('00.00.00') String deadline,
  }) = _CalculatorState;
}
