import 'package:vocavibe/features/auth/domain/models/user_model.dart';

abstract class AuthRepository {
  Future<UserModel> login({
    required String emailOrPhone,
    required String otpCode,
  });
  
  Future<void> logout();
  
  Future<bool> isLoggedIn();
  
  Future<UserModel?> getCurrentUser();
}

// Mock implementation for Stage 1
class MockAuthRepository implements AuthRepository {
  @override
  Future<UserModel> login({
    required String emailOrPhone,
    required String otpCode,
  }) async {
    // This will be replaced with real implementation in later stages
    throw UnimplementedError('Real auth repository not implemented yet');
  }

  @override
  Future<void> logout() async {
    // This will be replaced with real implementation in later stages
    throw UnimplementedError('Real auth repository not implemented yet');
  }

  @override
  Future<bool> isLoggedIn() async {
    // This will be replaced with real implementation in later stages
    throw UnimplementedError('Real auth repository not implemented yet');
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    // This will be replaced with real implementation in later stages
    throw UnimplementedError('Real auth repository not implemented yet');
  }
}

