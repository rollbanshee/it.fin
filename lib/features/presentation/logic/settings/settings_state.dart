part of 'settings_cubit.dart';

@freezed
abstract class SettingsState with _$SettingsState {
  const factory SettingsState({
    @Default(SettingsModel()) SettingsModel settings,
    @Default('') String error,
  }) = _SettingsState;
}
