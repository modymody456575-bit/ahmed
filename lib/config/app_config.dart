import 'package:shared_preferences/shared_preferences.dart';

class AppConfig {
  static late SharedPreferences _prefs;
  static const String apiBaseUrl = 'https://api.example.com';
  static const int requestTimeoutSeconds = 30;

  static Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get prefs => _prefs;

  static String? getUserToken() => _prefs.getString('user_token');
  static Future<bool> saveUserToken(String token) => _prefs.setString('user_token', token);
  static Future<bool> clearUserToken() => _prefs.remove('user_token');
}
