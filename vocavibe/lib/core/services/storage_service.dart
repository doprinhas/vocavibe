import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _isLoggedInKey = 'isLoggedIn';
  static const String _userEmailKey = 'userEmail';
  static const String _userPhoneKey = 'userPhone';
  static const String _languageKey = 'language';

  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Login state
  static bool get isLoggedIn => _prefs.getBool(_isLoggedInKey) ?? false;
  static Future<bool> setLoggedIn(bool value) => _prefs.setBool(_isLoggedInKey, value);

  // User data
  static String? get userEmail => _prefs.getString(_userEmailKey);
  static Future<bool> setUserEmail(String value) => _prefs.setString(_userEmailKey, value);

  static String? get userPhone => _prefs.getString(_userPhoneKey);
  static Future<bool> setUserPhone(String value) => _prefs.setString(_userPhoneKey, value);

  // Language preference
  static String get language => _prefs.getString(_languageKey) ?? 'en';
  static Future<bool> setLanguage(String value) => _prefs.setString(_languageKey, value);

  // Clear all data (logout)
  static Future<bool> clearAll() async {
    return await _prefs.clear();
  }
}

