import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const String _themeKey = 'is_dark';
  static const String _langKey = 'language';
  static const String _loginKey = 'last_login';

  // Збереження теми
  Future<void> saveTheme(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDark);
  }

  // Завантаження теми (дефолт false)
  Future<bool> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_themeKey) ?? false;
  }

  // Збереження мови
  Future<void> saveLanguage(String lang) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_langKey, lang);
  }

  // Завантаження мови (дефолт 'uk')
  Future<String> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_langKey) ?? 'uk';
  }

  // Збереження дати в ISO 8601
  Future<void> saveLastLogin(DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_loginKey, date.toIso8601String());
  }

  // Завантаження дати
  Future<DateTime?> loadLastLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final dateStr = prefs.getString(_loginKey);
    return dateStr != null ? DateTime.parse(dateStr) : null;
  }

  // Очищення даних
  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}