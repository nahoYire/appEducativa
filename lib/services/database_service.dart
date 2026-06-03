import 'package:shared_preferences/shared_preferences.dart';

class DatabaseService {
  static const String _levelKey = 'user_level_';
  static const String _starsKey = 'user_stars_';
  static const String _coinsKey = 'user_coins_';
  static const String _unlockedItemsKey = 'unlocked_items_';
  static const String _companionKey = 'current_companion_';
  static const String _passKey = 'user_pass_';

  Future<bool> registerOrLogin(String name, String password) async {
    final prefs = await SharedPreferences.getInstance();
    String? storedPass = prefs.getString(_passKey + name);
    if (storedPass == null) {
      await prefs.setString(_passKey + name, password);
      return true;
    }
    return storedPass == password;
  }

  Future<void> saveProgress(String name, int level, int stars, int coins) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_levelKey + name, level);
    await prefs.setInt(_starsKey + name, stars);
    await prefs.setInt(_coinsKey + name, coins);
  }

  Future<void> saveUnlockedItems(String name, List<String> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_unlockedItemsKey + name, items);
  }

  Future<List<String>> getUnlockedItems(String name) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_unlockedItemsKey + name) ?? ['🐘'];
  }

  Future<void> saveCompanion(String name, String companion) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_companionKey + name, companion);
  }

  Future<String> getCompanion(String name) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_companionKey + name) ?? '🐘';
  }

  Future<Map<String, int>> getProgress(String name) async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'level': prefs.getInt(_levelKey + name) ?? 1,
      'stars': prefs.getInt(_starsKey + name) ?? 0,
      'coins': prefs.getInt(_coinsKey + name) ?? 0,
    };
  }
}
