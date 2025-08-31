import 'package:go_router/go_router.dart';
import 'package:vocavibe/core/services/storage_service.dart';
import 'package:vocavibe/features/auth/presentation/screens/login_screen.dart';
import 'package:vocavibe/features/conversation/presentation/screens/conversation_placeholder_screen.dart';
import 'package:vocavibe/features/settings/presentation/screens/settings_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      // Check if user is logged in
      final isLoggedIn = StorageService.isLoggedIn;
      
      // If trying to access login but already logged in, redirect to conversation
      if (state.matchedLocation == '/login' && isLoggedIn) {
        return '/conversation';
      }
      
      // If trying to access protected routes but not logged in, redirect to login
      if (!isLoggedIn && state.matchedLocation != '/login') {
        return '/login';
      }
      
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/conversation',
        name: 'conversation',
        builder: (context, state) => const ConversationPlaceholderScreen(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}
