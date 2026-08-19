import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager/core/constants/storage_keys.dart';

class PreferencesLocalDataSource {
  PreferencesLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  String? getLastUserId() => _prefs.getString(StorageKeys.lastUserId);

  Future<void> setLastUserId(String userId) {
    return _prefs.setString(StorageKeys.lastUserId, userId);
  }

  Future<void> clearLastUserId() {
    return _prefs.remove(StorageKeys.lastUserId);
  }

  ThemeMode getThemeMode() {
    return switch (_prefs.getString(StorageKeys.themeMode)) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  DateTime? getLastTaskPullAt(String userId) {
    final millis = _prefs.getInt('${StorageKeys.taskPullAtPrefix}$userId');
    if (millis == null) {
      return null;
    }
    return DateTime.fromMillisecondsSinceEpoch(millis, isUtc: true);
  }

  Future<void> setLastTaskPullAt(String userId, DateTime value) {
    return _prefs.setInt(
      '${StorageKeys.taskPullAtPrefix}$userId',
      value.toUtc().millisecondsSinceEpoch,
    );
  }

  Future<void> setThemeMode(ThemeMode mode) {
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    return _prefs.setString(StorageKeys.themeMode, value);
  }
}
