import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vocavibe/app/app.dart';
import 'package:vocavibe/core/services/storage_service.dart';
import 'package:vocavibe/features/auth/presentation/providers/auth_provider.dart';
import 'package:vocavibe/features/conversation/presentation/providers/conversation_provider.dart';
import 'package:vocavibe/features/settings/presentation/providers/settings_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize storage service
  await StorageService.init();
  
  runApp(
    MultiProvider(
      providers: [
        // Individual feature providers
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ConversationProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ],
      child: const VocavibeApp(),
    ),
  );
}
