import 'package:shared_preferences/shared_preferences.dart';

/// Service for handling local storage operations
class StorageService {
  final SharedPreferences _prefs;
  
  StorageService(this._prefs);
  
  /// Save a string value
  Future<bool> saveString(String key, String value) async {
    return await _prefs.setString(key, value);
  }
  
  /// Get a string value
  String? getString(String key) {
    return _prefs.getString(key);
  }
  
  /// Save an integer value
  Future<bool> saveInt(String key, int value) async {
    return await _prefs.setInt(key, value);
  }
  
  /// Get an integer value
  int? getInt(String key) {
    return _prefs.getInt(key);
  }
  
  /// Save a boolean value
  Future<bool> saveBool(String key, bool value) async {
    return await _prefs.setBool(key, value);
  }
  
  /// Get a boolean value
  bool? getBool(String key) {
    return _prefs.getBool(key);
  }
  
  /// Remove a value
  Future<bool> remove(String key) async {
    return await _prefs.remove(key);
  }
  
  /// Clear all values
  Future<bool> clear() async {
    return await _prefs.clear();
  }
}
