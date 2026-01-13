import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPreferences {
  static const _key = 'isOnboardingCompleted';

  static Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }

  static Future<void> setOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_key, true);
  }
}
