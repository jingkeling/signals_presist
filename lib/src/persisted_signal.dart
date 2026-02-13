import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';

import 'key_value_store.dart';

/// 可持久化的 Signal，继承自 [FlutterSignal] 并混入 [PersistedSignalMixin]。
///
/// 用于创建在应用重启后仍能保持状态的响应式数据。
abstract class PersistedSignal<T> extends FlutterSignal<T>
    with PersistedSignalMixin<T> {
  PersistedSignal(
    super.internalValue, {
    super.autoDispose,
    super.debugLabel,
    required this.key,
    required this.store,
  });

  @override
  final String key;

  @override
  final KeyValueStore store;
}

/// 为 Signal 提供持久化能力的 mixin，自动处理数据的加载和保存。
///
/// 当 Signal 的值被读取时，会自动从 [KeyValueStore] 加载数据；
/// 当 Signal 的值被写入时，会自动将数据保存到 [KeyValueStore]。
mixin PersistedSignalMixin<T> on Signal<T> {
  /// 持久化存储所使用的 key
  String get key;

  /// 持久化存储的后端实现
  KeyValueStore get store;

  /// 是否已从存储中加载完毕
  bool loaded = false;

  /// 初始化：从存储中加载数据
  Future<void> init() async {
    try {
      final val = await load();
      super.value = val;
    } catch (e) {
      debugPrint('Error loading persisted signal: $e');
    } finally {
      loaded = true;
    }
  }

  @override
  T get value {
    if (!loaded) init().ignore();
    return super.value;
  }

  @override
  set value(T value) {
    super.value = value;
    save(value).ignore();
  }

  /// 从存储中加载数据
  Future<T> load() async {
    final val = await store.getItem(key);
    if (val == null) return value;
    return decode(val);
  }

  /// 将数据保存到存储中
  Future<void> save(T value) async {
    final str = encode(value);
    await store.setItem(key, str);
  }

  /// 将存储中的字符串解码为目标类型，默认使用 [jsonDecode]
  T decode(String value) => jsonDecode(value);

  /// 将目标类型编码为字符串用于存储，默认使用 [jsonEncode]
  String encode(T value) => jsonEncode(value);
}

/// 创建一个持久化 Signal 的工厂方法。
///
/// - [key]：持久化存储的键名
/// - [initialValue]：初始值（在从存储加载之前使用）
/// - [store]：持久化存储的后端实现
/// - [decode]：自定义解码方法（可选）
/// - [encode]：自定义编码方法（可选）
///
/// 基本类型（int、double、bool、String）示例：
/// ```dart
/// final counter = persistedSignal<int>(
///   key: 'counter',
///   initialValue: 0,
///   store: myStore,
/// );
/// ```
///
/// 自定义对象示例：
/// ```dart
/// final userInfo = persistedSignal<UserInfo?>(
///   key: 'userInfo',
///   initialValue: null,
///   store: myStore,
///   decode: (value) => UserInfo.fromJson(jsonDecode(value)),
///   encode: (value) => jsonEncode(value?.toJson()),
/// );
/// ```
PersistedSignal<T> persistedSignal<T>({
  required String key,
  required T initialValue,
  required KeyValueStore store,
  T Function(String)? decode,
  String Function(T)? encode,
}) {
  return _GenericPersistedSignal<T>(
    initialValue,
    key: key,
    store: store,
    decode: decode,
    encode: encode,
  );
}

class _GenericPersistedSignal<T> extends PersistedSignal<T> {
  final T Function(String)? _decode;
  final String Function(T)? _encode;

  _GenericPersistedSignal(
    super.internalValue, {
    required super.key,
    required super.store,
    T Function(String)? decode,
    String Function(T)? encode,
  })  : _decode = decode,
        _encode = encode;

  @override
  T decode(String value) =>
      _decode != null ? _decode(value) : super.decode(value);

  @override
  String encode(T value) =>
      _encode != null ? _encode(value) : super.encode(value);
}
