import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:vocavibe/core/utils/validators.dart';
import 'package:vocavibe/features/auth/presentation/providers/auth_provider.dart';
import 'package:vocavibe/shared/widgets/custom_button.dart';
import 'package:vocavibe/shared/widgets/custom_text_field.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailOrPhoneController = TextEditingController();
  final _otpController = TextEditingController();
  final _emailOrPhoneFocusNode = FocusNode();
  final _otpFocusNode = FocusNode();

  bool _isEmail = true;

  @override
  void dispose() {
    _emailOrPhoneController.dispose();
    _otpController.dispose();
    _emailOrPhoneFocusNode.dispose();
    _otpFocusNode.dispose();
    super.dispose();
  }

  void _toggleInputType() {
    setState(() {
      _isEmail = !_isEmail;
      _emailOrPhoneController.clear();
      _otpController.clear();
    });
  }

  String? _validateEmailOrPhone(String? value) {
    if (_isEmail) {
      return Validators.validateEmail(value);
    } else {
      return Validators.validatePhone(value);
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    final success = await authProvider.login(
      emailOrPhone: _emailOrPhoneController.text.trim(),
      otpCode: _otpController.text.trim(),
    );

    if (success && mounted) {
      // Navigate to conversation screen
      Navigator.of(context).pushReplacementNamed('/conversation');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Input type toggle
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: 'Email',
                  backgroundColor: _isEmail 
                      ? theme.colorScheme.primary 
                      : theme.colorScheme.outline,
                  textColor: _isEmail 
                      ? theme.colorScheme.onPrimary 
                      : theme.colorScheme.onSurface,
                  onPressed: _toggleInputType,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CustomButton(
                  text: 'Phone',
                  backgroundColor: !_isEmail 
                      ? theme.colorScheme.primary 
                      : theme.colorScheme.outline,
                  textColor: !_isEmail 
                      ? theme.colorScheme.onPrimary 
                      : theme.colorScheme.onSurface,
                  onPressed: _toggleInputType,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Email or Phone field
          CustomTextField(
            label: _isEmail ? 'Email' : 'Phone Number',
            hint: _isEmail ? 'Enter your email' : 'Enter your phone number',
            controller: _emailOrPhoneController,
            validator: _validateEmailOrPhone,
            keyboardType: _isEmail ? TextInputType.emailAddress : TextInputType.phone,
            prefixIcon: Icon(_isEmail ? Icons.email : Icons.phone),
            focusNode: _emailOrPhoneFocusNode,
            onSubmitted: (_) => _otpFocusNode.requestFocus(),
          ),
          
          const SizedBox(height: 16),
          
          // OTP field
          CustomTextField(
            label: 'OTP Code',
            hint: 'Enter OTP code',
            controller: _otpController,
            validator: Validators.validateOTP,
            keyboardType: TextInputType.number,
            prefixIcon: const Icon(Icons.lock),
            focusNode: _otpFocusNode,
            maxLength: 8,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            onSubmitted: (_) => _submitForm(),
          ),
          
          const SizedBox(height: 24),
          
          // Mock notice
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer.withOpacity(0.3),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: theme.colorScheme.primaryContainer,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: theme.colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'This is a mock login for testing. Any credentials will work.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Login button
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              return CustomButton(
                text: 'Login',
                onPressed: _submitForm,
                isLoading: authProvider.isLoading,
                isEnabled: _emailOrPhoneController.text.isNotEmpty && 
                           _otpController.text.isNotEmpty,
              );
            },
          ),
          
          const SizedBox(height: 16),
          
          // Error message
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              if (authProvider.error != null) {
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: theme.colorScheme.error,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          authProvider.error!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onErrorContainer,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: authProvider.clearError,
                        icon: Icon(
                          Icons.close,
                          color: theme.colorScheme.error,
                          size: 20,
                        ),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}

