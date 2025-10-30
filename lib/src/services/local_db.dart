import 'package:hive_flutter/hive_flutter.dart';

class LocalDb {
  static const String favoritesBox = 'favorites_box';
  static const String settingsBox = 'settings_box';
  static const String savedBox = 'saved_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<String>(favoritesBox);
    await Hive.openBox<String>(savedBox);
    await Hive.openBox(settingsBox);
  }

  // Favorites
  static Box<String> get _fav => Hive.box<String>(favoritesBox);
  static List<String> getFavoriteIds() => _fav.values.toList();
  static bool isFavorite(String id) => _fav.containsKey(id);
  static Future<void> setFavorite(String id, bool value) async {
    if (value) {
      await _fav.put(id, id);
    } else {
      await _fav.delete(id);
    }
  }

  // Saved media: key = mediaId, value = filePath
  static Box<String> get _saved => Hive.box<String>(savedBox);
  static Map<String, String> getSavedMap() => Map<String, String>.from(_saved.toMap());
  static Future<void> putSaved(String id, String path) async => _saved.put(id, path);
  static Future<void> removeSaved(String id) async => _saved.delete(id);

  // Settings
  static Box get _settings => Hive.box(settingsBox);
  static bool getAutoSave() => _settings.get('auto_save', defaultValue: false) as bool;
  static Future<void> setAutoSave(bool v) async => _settings.put('auto_save', v);
  static String getThemeMode() => _settings.get('theme_mode', defaultValue: 'system') as String;
  static Future<void> setThemeMode(String mode) async => _settings.put('theme_mode', mode);
  static int getAccentColor() => _settings.get('accent_color', defaultValue: 0xFF008577) as int;
  static Future<void> setAccentColor(int color) async => _settings.put('accent_color', color);
}