import 'package:flutter/material.dart';
import 'package:vocavibe/features/settings/domain/models/settings_model.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsModel _settings = SettingsModel.defaultSettings();
  bool _isLoading = false;

  SettingsModel get settings => _settings;
  bool get isLoading => _isLoading;

  SettingsProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    // TODO: Load settings from storage in later stages
    _settings = SettingsModel.defaultSettings();
    notifyListeners();
  }

  Future<void> updateLanguage(String language) async {
    _settings = _settings.copyWith(language: language);
    // TODO: Save to storage in later stages
    notifyListeners();
  }

  Future<void> updateLatencyPreference(String latencyPreference) async {
    _settings = _settings.copyWith(latencyPreference: latencyPreference);
    // TODO: Save to storage in later stages
    notifyListeners();
  }

  Future<void> updateNotificationsEnabled(bool enabled) async {
    _settings = _settings.copyWith(notificationsEnabled: enabled);
    // TODO: Save to storage in later stages
    notifyListeners();
  }

  Future<void> updateTheme(String theme) async {
    _settings = _settings.copyWith(theme: theme);
    // TODO: Save to storage in later stages
    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }
}

