import 'package:shared_preferences/shared_preferences.dart';
import 'package:signals_presist/signals_presist.dart';

/// 基于 SharedPreferencesAsync 新版 API 的 [KeyValueStore] 实现。
///
/// 使用 `SharedPreferencesAsync()` 直接创建实例，无需 await。
class SharedPreferencesAsyncStore implements KeyValueStore {
  SharedPreferencesAsyncStore();

  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  @override
  Future<String?> getItem(String key) async {
    return _prefs.getString(key);
  }

  @override
  Future<void> removeItem(String key) async {
    await _prefs.remove(key);
  }

  @override
  Future<void> setItem(String key, String value) async {
    await _prefs.setString(key, value);
  }
}
