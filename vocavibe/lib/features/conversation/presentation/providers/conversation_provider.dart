import 'package:flutter/material.dart';
import 'package:vocavibe/features/conversation/domain/models/conversation_model.dart';

class ConversationProvider extends ChangeNotifier {
  ConversationModel? _currentConversation;
  bool _isLoading = false;
  String? _error;

  ConversationModel? get currentConversation => _currentConversation;
  bool get isLoading => _isLoading;
  String? get error => _error;

  ConversationProvider() {
    _initialize();
  }

  void _initialize() {
    // TODO: Load conversation data in later stages
    _currentConversation = ConversationModel(
      id: 'mock_conversation_1',
      userId: 'mock_user',
      startedAt: DateTime.now(),
      language: 'en',
      rollingSummary: 'This is a mock conversation for Stage 1.',
      userProfile: {
        'name': 'Mock User',
        'language': 'en',
      },
      lastExchanges: [
        {
          'type': 'user',
          'text': 'Hello, this is a test message.',
          'timestamp': DateTime.now().toIso8601String(),
        },
        {
          'type': 'assistant',
          'text': 'Hi! This is a mock response for testing purposes.',
          'timestamp': DateTime.now().toIso8601String(),
        },
      ],
    );
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }
}

