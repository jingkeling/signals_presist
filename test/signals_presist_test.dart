import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:signals_presist/signals_presist.dart';

/// 内存存储实现，用于测试
class InMemoryStore implements KeyValueStore {
  final Map<String, String> _map = {};

  @override
  Future<void> setItem(String key, String value) async => _map[key] = value;

  @override
  Future<String?> getItem(String key) async => _map[key];

  @override
  Future<void> removeItem(String key) async => _map.remove(key);
}

void main() {
  group('persistedSignal', () {
    late InMemoryStore store;

    setUp(() {
      store = InMemoryStore();
    });

    test('should create with initial value', () {
      final counter = persistedSignal<int>(
        key: 'counter',
        initialValue: 0,
        store: store,
      );
      expect(counter.value, 0);
    });

    test('should save value on set', () async {
      final counter = persistedSignal<int>(
        key: 'counter',
        initialValue: 0,
        store: store,
      );
      counter.value = 42;
      // 等待异步保存完成
      await Future<void>.delayed(Duration.zero);
      final stored = await store.getItem('counter');
      expect(stored, '42');
    });

    test('should load value from store', () async {
      await store.setItem('counter', '99');
      final counter = persistedSignal<int>(
        key: 'counter',
        initialValue: 0,
        store: store,
      );
      await counter.init();
      expect(counter.value, 99);
    });

    test('should support custom encode/decode', () async {
      final signal = persistedSignal<Map<String, dynamic>>(
        key: 'test',
        initialValue: {},
        store: store,
        decode: (value) => Map<String, dynamic>.from(
          jsonDecode(value) as Map,
        ),
        encode: (value) => jsonEncode(value),
      );
      signal.value = {'name': 'test', 'count': 1};
      await Future<void>.delayed(Duration.zero);
      final stored = await store.getItem('test');
      expect(stored, '{"name":"test","count":1}');
    });

    test('should support nullable types', () async {
      final signal = persistedSignal<String?>(
        key: 'nullable',
        initialValue: null,
        store: store,
      );
      expect(signal.value, null);
      signal.value = 'hello';
      await Future<void>.delayed(Duration.zero);
      final stored = await store.getItem('nullable');
      expect(stored, '"hello"');
    });
  });
}
