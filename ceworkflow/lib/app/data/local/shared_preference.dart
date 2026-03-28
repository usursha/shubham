import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SharedPrefUtils {
  static final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  // Saves a boolean value with the given key to FlutterSecureStorage
  static Future<void> saveBool(String key, bool value) async {
    await _secureStorage.write(key: key, value: value.toString());
  }

  // Saves an integer value with the given key to FlutterSecureStorage
  static Future<void> saveInt(String key, int value) async {
    await _secureStorage.write(key: key, value: value.toString());
  }

  // Saves a double value with the given key to FlutterSecureStorage
  static Future<void> saveDouble(String key, double value) async {
    await _secureStorage.write(key: key, value: value.toString());
  }

  // Saves a string value with the given key to FlutterSecureStorage
  static Future<void> saveString(String key, String value) async {
    await _secureStorage.write(key: key, value: value);
  }

  // Saves a list of strings with the given key to FlutterSecureStorage
  static Future<void> saveStringList(String key, List<String> value) async {
    await _secureStorage.write(key: key, value: value.join(','));
  }

  // Retrieves a boolean value with the given key from FlutterSecureStorage
  static Future<bool?> getBool(String key) async {
    String? value = await _secureStorage.read(key: key);
    return value == null ? null : value.toLowerCase() == 'true';
  }

  // Retrieves an integer value with the given key from FlutterSecureStorage
  static Future<int?> getInt(String key) async {
    String? value = await _secureStorage.read(key: key);
    return value == null ? null : int.tryParse(value);
  }

  // Retrieves a double value with the given key from FlutterSecureStorage
  static Future<double?> getDouble(String key) async {
    String? value = await _secureStorage.read(key: key);
    return value == null ? null : double.tryParse(value);
  }

  // Retrieves a string value with the given key from FlutterSecureStorage
  static Future<String?> getString(String key) async {
    return await _secureStorage.read(key: key);
  }

  // Retrieves a list of strings with the given key from FlutterSecureStorage
  static Future<List<String>?> getStringList(String key) async {
    String? value = await _secureStorage.read(key: key);
    return value == null ? null : value.split(',');
  }

  // Removing data from FlutterSecureStorage
  static Future<void> removeData(String key) async {
    await _secureStorage.delete(key: key);
  }

  // Clearing all data from FlutterSecureStorage
  static Future<void> clearData() async {
    await _secureStorage.deleteAll();
  }
}