part of 'loan_terms_cubit.dart';

@freezed
abstract class LoanTermsState with _$LoanTermsState {
  const factory LoanTermsState({
    @Default(false) bool accepted,
    @Default(false) bool checkbox,
    @Default(false) bool isLoading,
    @Default('') String error,
  }) = _LoanTermsState;
}
