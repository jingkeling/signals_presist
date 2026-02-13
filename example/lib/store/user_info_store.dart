import 'dart:convert';

import 'package:example/model/user_info.dart';
import 'package:signals_presist/signals_presist.dart';

import '../utils/shared_preferences_async_store.dart';

/// 示例：用户信息模型

/// 用户信息持久化 Signal 示例
///
/// 自定义对象需要提供 encode/decode 方法来处理序列化/反序列化。
final userInfoSignal = persistedSignal<UserInfo?>(
  initialValue: null,
  key: 'userInfo',
  store: SharedPreferencesAsyncStore(),
  decode: (value) => UserInfo.fromJson(jsonDecode(value)),
  encode: (value) => jsonEncode(value?.toJson()),
);

/// 清除用户信息
void clearUserInfo() {
  userInfoSignal.value = null;
}

/// 更新用户信息
void updateUserInfo(UserInfo info) {
  userInfoSignal.value = info;
}
