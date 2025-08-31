class AppConstants {
  // App info
  static const String appName = 'Vocavibe';
  static const String appVersion = '0.1.0';
  
  // Storage keys
  static const String storageIsLoggedIn = 'isLoggedIn';
  static const String storageUserEmail = 'userEmail';
  static const String storageUserPhone = 'userPhone';
  static const String storageLanguage = 'language';
  
  // Validation
  static const int minOTPLength = 4;
  static const int maxOTPLength = 8;
  
  // Mock delay (for simulating network calls)
  static const Duration mockDelay = Duration(milliseconds: 500);
  
  // Supported languages
  static const List<String> supportedLanguages = ['en', 'he'];
  static const String defaultLanguage = 'en';
}

