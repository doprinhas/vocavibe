import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vocavibe/features/auth/presentation/providers/auth_provider.dart';
import 'package:vocavibe/features/conversation/presentation/providers/conversation_provider.dart';
import 'package:vocavibe/shared/widgets/custom_button.dart';

class ConversationPlaceholderScreen extends StatelessWidget {
  const ConversationPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversation'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).pushNamed('/settings');
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // App icon
              Icon(
                Icons.mic,
                size: 64,
                color: theme.colorScheme.primary,
              ),
              
              const SizedBox(height: 24),
              
              // Title
              Text(
                'Conversation Screen',
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              // Subtitle
              Text(
                'This is a placeholder for the conversation feature',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 32),
              
              // Mock conversation info
              Consumer<ConversationProvider>(
                builder: (context, conversationProvider, child) {
                  final conversation = conversationProvider.currentConversation;
                  if (conversation == null) {
                    return const Text('No conversation loaded');
                  }
                  
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Current Conversation',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text('ID: ${conversation.id}'),
                              Text('Language: ${conversation.language}'),
                              Text('Started: ${conversation.startedAt.toString().substring(0, 19)}'),
                              if (conversation.rollingSummary != null) ...[
                                const SizedBox(height: 8),
                                Text(
                                  'Summary: ${conversation.rollingSummary}',
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      if (conversation.lastExchanges != null && conversation.lastExchanges!.isNotEmpty) ...[
                        Text(
                          'Recent Exchanges',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...conversation.lastExchanges!.map((exchange) {
                          final isUser = exchange['type'] == 'user';
                          return Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            color: isUser 
                                ? theme.colorScheme.primaryContainer.withOpacity(0.3)
                                : theme.colorScheme.secondaryContainer.withOpacity(0.3),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  Icon(
                                    isUser ? Icons.person : Icons.smart_toy,
                                    size: 20,
                                    color: isUser 
                                        ? theme.colorScheme.primary 
                                        : theme.colorScheme.secondary,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      exchange['text'] as String,
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ],
                    ],
                  );
                },
              ),
              
              const Spacer(),
              
              // Action buttons
              Column(
                children: [
                  CustomButton(
                    text: 'Start Recording (Coming Soon)',
                    onPressed: null, // Disabled for now
                    isEnabled: false,
                  ),
                  
                  const SizedBox(height: 16),
                  
                  CustomButton(
                    text: 'Logout',
                    onPressed: () async {
                      final authProvider = context.read<AuthProvider>();
                      await authProvider.logout();
                      if (context.mounted) {
                        Navigator.of(context).pushReplacementNamed('/login');
                      }
                    },
                    backgroundColor: theme.colorScheme.error,
                    textColor: theme.colorScheme.onError,
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Footer
              Text(
                'Stage 1: Mock UI (No Backend)',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

