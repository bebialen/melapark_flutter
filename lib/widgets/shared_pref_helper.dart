import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  static const String _loginTokenKey = 'login_token';
  static const String _termsAcceptedKey = 'terms_accepted';
  static const String _location = 'location';

  static Future<String?> getLoginToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_loginTokenKey);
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

  static Future<void> saveLocation(double latitude, double longitude) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_location, "$latitude#$longitude");
  }

  static Future<List<String>?> getLocation() async {
    final prefs = await SharedPreferences.getInstance();
    String? location = prefs.getString(_location);
    if (location != null) {
      return location.split("#");
    }
    return null;
  }
}
