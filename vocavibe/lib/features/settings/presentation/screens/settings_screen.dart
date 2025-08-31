import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vocavibe/features/settings/presentation/providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Consumer<SettingsProvider>(
          builder: (context, settingsProvider, child) {
            final settings = settingsProvider.settings;
            
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Language setting
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.language),
                    title: const Text('Language'),
                    subtitle: Text(settings.language.toUpperCase()),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      _showLanguageDialog(context, settingsProvider);
                    },
                  ),
                ),
                
                const SizedBox(height: 8),
                
                // Latency preference
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.speed),
                    title: const Text('Latency Preference'),
                    subtitle: Text(_getLatencyDisplayName(settings.latencyPreference)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      _showLatencyDialog(context, settingsProvider);
                    },
                  ),
                ),
                
                const SizedBox(height: 8),
                
                // Notifications
                Card(
                  child: SwitchListTile(
                    secondary: const Icon(Icons.notifications),
                    title: const Text('Notifications'),
                    subtitle: const Text('Enable push notifications'),
                    value: settings.notificationsEnabled,
                    onChanged: (value) {
                      settingsProvider.updateNotificationsEnabled(value);
                    },
                  ),
                ),
                
                const SizedBox(height: 8),
                
                // Theme
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.palette),
                    title: const Text('Theme'),
                    subtitle: Text(_getThemeDisplayName(settings.theme)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      _showThemeDialog(context, settingsProvider);
                    },
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Info section
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'App Information',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text('Version: 0.1.0'),
                        Text('Stage: 1 - Mock UI'),
                        Text('Backend: Not implemented yet'),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  String _getLatencyDisplayName(String latency) {
    switch (latency) {
      case 'low':
        return 'Low (Fast response)';
      case 'medium':
        return 'Medium (Balanced)';
      case 'high':
        return 'High (Better quality)';
      default:
        return 'Medium (Balanced)';
    }
  }

  String _getThemeDisplayName(String theme) {
    switch (theme) {
      case 'light':
        return 'Light';
      case 'dark':
        return 'Dark';
      case 'system':
        return 'System';
      default:
        return 'System';
    }
  }

  void _showLanguageDialog(BuildContext context, SettingsProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('English'),
              value: 'en',
              groupValue: provider.settings.language,
              onChanged: (value) {
                if (value != null) {
                  provider.updateLanguage(value);
                  Navigator.of(context).pop();
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('Hebrew'),
              value: 'he',
              groupValue: provider.settings.language,
              onChanged: (value) {
                if (value != null) {
                  provider.updateLanguage(value);
                  Navigator.of(context).pop();
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLatencyDialog(BuildContext context, SettingsProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Latency Preference'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('Low (Fast response)'),
              subtitle: const Text('Prioritizes speed over quality'),
              value: 'low',
              groupValue: provider.settings.latencyPreference,
              onChanged: (value) {
                if (value != null) {
                  provider.updateLatencyPreference(value);
                  Navigator.of(context).pop();
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('Medium (Balanced)'),
              subtitle: const Text('Balanced speed and quality'),
              value: 'medium',
              groupValue: provider.settings.latencyPreference,
              onChanged: (value) {
                if (value != null) {
                  provider.updateLatencyPreference(value);
                  Navigator.of(context).pop();
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('High (Better quality)'),
              subtitle: const Text('Prioritizes quality over speed'),
              value: 'high',
              groupValue: provider.settings.latencyPreference,
              onChanged: (value) {
                if (value != null) {
                  provider.updateLatencyPreference(value);
                  Navigator.of(context).pop();
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showThemeDialog(BuildContext context, SettingsProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Theme'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('Light'),
              value: 'light',
              groupValue: provider.settings.theme,
              onChanged: (value) {
                if (value != null) {
                  provider.updateTheme(value);
                  Navigator.of(context).pop();
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('Dark'),
              value: 'dark',
              groupValue: provider.settings.theme,
              onChanged: (value) {
                if (value != null) {
                  provider.updateTheme(value);
                  Navigator.of(context).pop();
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('System'),
              subtitle: const Text('Follows system theme'),
              value: 'system',
              groupValue: provider.settings.theme,
              onChanged: (value) {
                if (value != null) {
                  provider.updateTheme(value);
                  Navigator.of(context).pop();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

