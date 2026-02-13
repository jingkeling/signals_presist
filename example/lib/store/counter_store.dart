import 'package:signals_presist/signals_presist.dart';

import '../utils/shared_preferences_async_store.dart';

/// 计数器持久化 Signal 示例
///
/// 基本类型 int 无需自定义 encode/decode，jsonEncode/jsonDecode 会自动处理。
final counterSignal = persistedSignal<int>(initialValue: 0, key: 'counter', store: SharedPreferencesAsyncStore());

/// 自增
void increment() {
  counterSignal.value++;
}

/// 自减
void decrement() {
  counterSignal.value--;
}
