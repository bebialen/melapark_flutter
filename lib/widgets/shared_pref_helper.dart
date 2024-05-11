import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  static const String _loginTokenKey = 'login_token';
  static const String _termsAcceptedKey = 'terms_accepted';

  static Future<String?> getLoginToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_loginTokenKey).toString();
  }

  static Future<void> saveLoginToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_loginTokenKey, token);
  }

  static Future<void> clearLoginToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_loginTokenKey);
  }

  static Future<bool> getTermsAccepted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_termsAcceptedKey) ?? false;
  }

  static Future<void> saveTermsAccepted(bool accepted) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_termsAcceptedKey, accepted);
  }
}
