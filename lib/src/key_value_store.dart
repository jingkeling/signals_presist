/// 定义键值存储的接口，用于数据的持久化存储。
///
/// 实现此接口来提供不同的持久化后端，例如 SharedPreferences、Hive、SQLite 等。
///
/// ```dart
/// class MyCustomStore implements KeyValueStore {
///   @override
///   Future<void> setItem(String key, String value) async { /* ... */ }
///
///   @override
///   Future<String?> getItem(String key) async { /* ... */ }
///
///   @override
///   Future<void> removeItem(String key) async { /* ... */ }
/// }
/// ```
abstract class KeyValueStore {
  /// 存储一个键值对
  Future<void> setItem(String key, String value);

  /// 根据 key 获取值，如果不存在则返回 null
  Future<String?> getItem(String key);

  /// 根据 key 移除对应的数据
  Future<void> removeItem(String key);
}
