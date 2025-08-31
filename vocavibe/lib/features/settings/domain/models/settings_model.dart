class SettingsModel {
  final String language;
  final String latencyPreference;
  final bool notificationsEnabled;
  final String theme;

  const SettingsModel({
    required this.language,
    required this.latencyPreference,
    required this.notificationsEnabled,
    required this.theme,
  });

  factory SettingsModel.defaultSettings() {
    return const SettingsModel(
      language: 'en',
      latencyPreference: 'medium',
      notificationsEnabled: true,
      theme: 'system',
    );
  }

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    return SettingsModel(
      language: json['language'] as String? ?? 'en',
      latencyPreference: json['latency_preference'] as String? ?? 'medium',
      notificationsEnabled: json['notifications_enabled'] as bool? ?? true,
      theme: json['theme'] as String? ?? 'system',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'language': language,
      'latency_preference': latencyPreference,
      'notifications_enabled': notificationsEnabled,
      'theme': theme,
    };
  }

  SettingsModel copyWith({
    String? language,
    String? latencyPreference,
    bool? notificationsEnabled,
    String? theme,
  }) {
    return SettingsModel(
      language: language ?? this.language,
      latencyPreference: latencyPreference ?? this.latencyPreference,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      theme: theme ?? this.theme,
    );
  }

  @override
  String toString() {
    return 'SettingsModel(language: $language, latencyPreference: $latencyPreference, notificationsEnabled: $notificationsEnabled, theme: $theme)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SettingsModel &&
        other.language == language &&
        other.latencyPreference == latencyPreference &&
        other.notificationsEnabled == notificationsEnabled &&
        other.theme == theme;
  }

  @override
  int get hashCode {
    return language.hashCode ^
           latencyPreference.hashCode ^
           notificationsEnabled.hashCode ^
           theme.hashCode;
  }
}

