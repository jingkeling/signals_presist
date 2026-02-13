import 'package:shared_preferences/shared_preferences.dart';
import 'package:signals_presist/signals_presist.dart';

/// 基于 SharedPreferences 旧版 API 的 [KeyValueStore] 实现。
///
/// 使用 `SharedPreferences.getInstance()` 获取实例。
class SharedPreferencesLegacyStore implements KeyValueStore {
  SharedPreferencesLegacyStore();

  SharedPreferences? _prefs;

  Future<SharedPreferences> _init() async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  @override
  Future<String?> getItem(String key) async {
    final prefs = await _init();
    return prefs.getString(key);
  }

  @override
  Future<void> removeItem(String key) async {
    final prefs = await _init();
    prefs.remove(key);
  }

  @override
  Future<void> setItem(String key, String value) async {
    final prefs = await _init();
    prefs.setString(key, value);
  }
}
