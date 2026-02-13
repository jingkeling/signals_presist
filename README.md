# signals_presist

`signals_presist` 是给 [signals_flutter](https://pub.dev/packages/signals_flutter) 用的持久化工具。
把 `signal` 换成 `persistedSignal`，值变更会自动保存，重启后自动恢复。

## 安装

```yaml
dependencies:
  signals_presist:
    path: ../signals_presist
```

使用 Git 时，建议固定 `tag` 版本号：

```yaml
dependencies:
  signals_presist:
    git:
      url: https://github.com/jingkeling/signals_presist.git
      ref: v0.0.1
```

## 1. 先看最简单调用

#### A、先看 `Signals` 的调用方式：

```dart
import 'package:signals_flutter/signals_flutter.dart';

final counterSignal = signal<int>(0);

print(counterSignal.value); // 读取
counterSignal.value++; // 写入
counterSignal.value = 10; // 写入
```

#### B、对比 `persistedSignal`（调用方式一样，但会自动完成持久化）：

```dart
import 'package:signals_presist/signals_presist.dart';

final counterSignal = persistedSignal<int>(
  key: 'counter',
  initialValue: 0,
  store: SharedPreferencesAsyncStore(),
);

print(counterSignal.value); // 读取
counterSignal.value++; // 写入并自动持久化
counterSignal.value = 10; // 写入并自动持久化
```

## 2. `store` 是什么（如何自定义存储）

`persistedSignal` 支持自定义储存库， `store`  配置是用来指定储存库。
只要实现 `KeyValueStore` 的 3 个方法（增/查/删）即可：

```dart
abstract class KeyValueStore {
  Future<void> setItem(String key, String value);
  Future<String?> getItem(String key);
  Future<void> removeItem(String key);
}
```

### SharedPreferencesAsyncStore 示例

```dart
import 'package:shared_preferences/shared_preferences.dart';
import 'package:signals_presist/signals_presist.dart';

class SharedPreferencesAsyncStore implements KeyValueStore {
  SharedPreferencesAsyncStore();

  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  @override
  Future<void> setItem(String key, String value) async {
    await _prefs.setString(key, value);
  }

  @override
  Future<String?> getItem(String key) async {
    return _prefs.getString(key);
  }

  @override
  Future<void> removeItem(String key) async {
    await _prefs.remove(key);
  }
}
```

## 3. 示例：计数器 Store

定义一个 `counter_store.dart`：

```dart
import 'package:signals_presist/signals_presist.dart';

import '../utils/shared_preferences_async_store.dart';

final counterSignal = persistedSignal<int>(
  initialValue: 0,
  key: 'counter',
  store: SharedPreferencesAsyncStore(),
);

void increment() {
  counterSignal.value++;
}

void decrement() {
  counterSignal.value--;
}
```

在任何地方直接调用：

```dart
import '../store/counter_store.dart';

void main() {
  print('before: ${counterSignal.value}');
  increment();
  increment();
  decrement();
  print('after: ${counterSignal.value}');
}
```

到这里基本已经可以完整使用 `persistedSignal` 了。

## 4. 和 HookWidget 组件结合使用

如果你在项目里使用 `HookWidget`，推荐直接用 `useExistingSignal` 订阅已有的 `persistedSignal`。

先添加依赖：

```yaml
dependencies:
  flutter_hooks:
  signals_hooks:
```

示例：

```dart
import 'package:flutter/material.dart';
import 'package:signals_hooks/signals_hooks.dart';

import '../store/counter_store.dart';

class CounterHookPage extends HookWidget {
  const CounterHookPage({super.key});

  @override
  Widget build(BuildContext context) {
    final count = useExistingSignal(counterSignal);

    return Scaffold(
      body: Center(child: Text('Count: ${count.value}')),
      floatingActionButton: FloatingActionButton(
        onPressed: increment,
        child: const Icon(Icons.add),
      ),
    );
  }
}
```

`count.value` 变化时，页面会自动响应更新。

## 5. 其他数据类型怎么定义 `persistedSignal`

这里只展示定义，不展开页面示例。

### `String`

```dart
final tokenSignal = persistedSignal<String>(
  key: 'token',
  initialValue: '',
  store: SharedPreferencesAsyncStore(),
);
```

### `bool`

```dart
final isLoginSignal = persistedSignal<bool>(
  key: 'isLogin',
  initialValue: false,
  store: SharedPreferencesAsyncStore(),
);
```

### 自定义对象（需要 `encode/decode`）

```dart
import 'dart:convert';

final userSignal = persistedSignal<UserInfo?>(
  key: 'user',
  initialValue: null,
  store: SharedPreferencesAsyncStore(),
  decode: (value) => UserInfo.fromJson(jsonDecode(value)),
  encode: (value) => jsonEncode(value?.toJson()),
);
```

### 列表对象（需要 `encode/decode`）

```dart
import 'dart:convert';

final dictSignal = persistedSignal<List<Dict>>(
  key: 'dicts',
  initialValue: [],
  store: SharedPreferencesAsyncStore(),
  decode: (value) => (jsonDecode(value) as List)
      .map((e) => Dict.fromJson(e as Map<String, dynamic>))
      .toList(),
  encode: (value) => jsonEncode(value.map((e) => e.toJson()).toList()),
);
```

## 6. API

### `persistedSignal<T>`

```dart
PersistedSignal<T> persistedSignal<T>({
  required String key,
  required T initialValue,
  required KeyValueStore store,
  T Function(String)? decode,
  String Function(T)? encode,
})
```

参数说明：

- `key`: 持久化 key
- `initialValue`: 初始值
- `store`: 存储后端
- `decode`: 自定义反序列化（可选）
- `encode`: 自定义序列化（可选）

### `KeyValueStore`

```dart
abstract class KeyValueStore {
  Future<void> setItem(String key, String value);
  Future<String?> getItem(String key);
  Future<void> removeItem(String key);
}
```

### 默认序列化规则

- 基础类型默认使用 `jsonEncode/jsonDecode`
- 自定义对象、复杂嵌套对象请显式传 `encode/decode`

## 7. 示例项目页面截图：

![示例项目页面](example_project_pages.jpg)



## License

MIT
