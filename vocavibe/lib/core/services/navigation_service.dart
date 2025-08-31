import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationService {
  static void navigateToLogin(BuildContext context) {
    context.go('/login');
  }

  static void navigateToConversation(BuildContext context) {
    context.go('/conversation');
  }

  static void navigateToSettings(BuildContext context) {
    context.go('/settings');
  }

  static void goBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    }
  }

  static void replaceToConversation(BuildContext context) {
    context.go('/conversation');
  }

  static void replaceToLogin(BuildContext context) {
    context.go('/login');
  }
}

