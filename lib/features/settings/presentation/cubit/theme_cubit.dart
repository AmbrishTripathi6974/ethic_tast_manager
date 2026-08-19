import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/core/preferences/preferences_local_data_source.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._preferences) : super(ThemeMode.system);

  final PreferencesLocalDataSource _preferences;

  void load() {
    emit(_preferences.getThemeMode());
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _preferences.setThemeMode(mode);
    emit(mode);
  }
}
