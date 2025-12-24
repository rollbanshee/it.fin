part of 'calculator_cubit.dart';

@freezed
abstract class CalculatorState with _$CalculatorState {
  const factory CalculatorState({
    UserModel? user,
    @Default(0) double amount,
    @Default(0) double term,
    @Default(0) int refundAmount,
    DateTime? deadline,
    @Default(false) bool isLoading,
    @Default('') String error,
    @Default(CalcModel()) CalcModel calc,
  }) = _CalculatorState;
}
