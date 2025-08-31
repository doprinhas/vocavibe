import 'package:flutter/material.dart';
import 'package:vocavibe/core/services/storage_service.dart';
import 'package:vocavibe/features/auth/domain/models/user_model.dart';
import 'package:vocavibe/features/auth/domain/usecases/login_usecase.dart';

class AuthProvider extends ChangeNotifier {
  final LoginUseCase _loginUseCase = LoginUseCase();
  
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _error;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _currentUser != null;

  AuthProvider() {
    _initialize();
  }

  Future<void> _initialize() async {
    await StorageService.init();
    final isLoggedIn = StorageService.isLoggedIn;
    if (isLoggedIn) {
      // TODO: Load user data from storage or API in later stages
      _currentUser = UserModel(
        id: 'stored_user',
        email: StorageService.userEmail,
        phone: StorageService.userPhone,
        name: 'Stored User',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  Future<bool> login({
    required String emailOrPhone,
    required String otpCode,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _currentUser = await _loginUseCase.execute(
        emailOrPhone: emailOrPhone,
        otpCode: otpCode,
      );

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    _error = null;
    await StorageService.clearAll();
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

