import 'package:vocavibe/core/services/storage_service.dart';
import 'package:vocavibe/features/auth/domain/models/user_model.dart';

class LoginUseCase {
  Future<UserModel> execute({
    required String emailOrPhone,
    required String otpCode,
  }) async {
    // TODO: In later stages, this will make actual API calls
    // For now, simulate a successful login with mock data
    
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Create mock user
    final user = UserModel(
      id: 'mock_user_${DateTime.now().millisecondsSinceEpoch}',
      email: emailOrPhone.contains('@') ? emailOrPhone : null,
      phone: emailOrPhone.contains('@') ? null : emailOrPhone,
      name: 'Mock User',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    
    // Store user data locally
    if (user.email != null) {
      await StorageService.setUserEmail(user.email!);
    }
    if (user.phone != null) {
      await StorageService.setUserPhone(user.phone!);
    }
    
    // Set login state
    await StorageService.setLoggedIn(true);
    
    return user;
  }
}

