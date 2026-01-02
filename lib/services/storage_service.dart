import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class StorageService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Save String
  static Future<bool> saveString(String key, String value) async {
    return await _prefs?.setString(key, value) ?? false;
  }

  // Get String
  static String? getString(String key) {
    return _prefs?.getString(key);
  }

  // Save Bool
  static Future<bool> saveBool(String key, bool value) async {
    return await _prefs?.setBool(key, value) ?? false;
  }

  // Get Bool
  static bool? getBool(String key) {
    return _prefs?.getBool(key);
  }

  // Save Int
  static Future<bool> saveInt(String key, int value) async {
    return await _prefs?.setInt(key, value) ?? false;
  }

  // Get Int
  static int? getInt(String key) {
    return _prefs?.getInt(key);
  }

  // Save List<String>
  static Future<bool> saveStringList(String key, List<String> value) async {
    return await _prefs?.setStringList(key, value) ?? false;
  }

  // Get List<String>
  static List<String>? getStringList(String key) {
    return _prefs?.getStringList(key);
  }

  // Save Object as JSON
  static Future<bool> saveObject(String key, dynamic value) async {
    final jsonString = json.encode(value);
    return await saveString(key, jsonString);
  }

  // Get Object from JSON
  static dynamic getObject(String key) {
    final jsonString = getString(key);
    if (jsonString != null) {
      return json.decode(jsonString);
    }
    return null;
  }

  // Remove
  static Future<bool> remove(String key) async {
    return await _prefs?.remove(key) ?? false;
  }

  // Clear all
  static Future<bool> clear() async {
    return await _prefs?.clear() ?? false;
  }

  // Check if key exists
  static bool containsKey(String key) {
    return _prefs?.containsKey(key) ?? false;
  }
}