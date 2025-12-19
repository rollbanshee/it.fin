// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/features/data/models/settings/settings_model.dart';
import 'package:it_fin_cloaca/features/domain/repository/settings_repo.dart';

part 'settings_state.dart';
part 'settings_cubit.freezed.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final SettingsRepo _settingsRepo;
  SettingsCubit(this._settingsRepo) : super(SettingsState()) {
    loadSettings();
  }

  Future<void> loadSettings() async {
    final result = await _settingsRepo.getSettings();
    result.fold((l) => emit(state.copyWith(error: l.message)), (settings) {
      emit(state.copyWith(settings: settings, error: ''));
    });
  }

  Future<void> saveSettings() async {
    final result = await _settingsRepo.setSettings(state.settings);
    result.fold((l) => emit(state.copyWith(error: l.message)), (user) {
      emit(state.copyWith(error: ''));
    });
  }

  void changeNotif() {
    final newSettings = state.settings.copyWith(
      notifEnabled: !state.settings.notifEnabled,
    );
    emit(state.copyWith(settings: newSettings));
    saveSettings();
  }
}
