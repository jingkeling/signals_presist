import 'dart:convert';

import 'package:example/model/dict.dart';
import 'package:signals_presist/signals_presist.dart';

import '../utils/shared_preferences_async_store.dart';

/// 字典数据持久化 Signal 示例
///
/// List 类型需要自定义 encode/decode 来处理列表元素的序列化/反序列化。
final dictSignal = persistedSignal<List<Dict>>(
  initialValue: [],
  key: 'dicts',
  store: SharedPreferencesAsyncStore(),
  decode: (value) => (jsonDecode(value) as List).map((e) => Dict.fromJson(e as Map<String, dynamic>)).toList(),
  encode: (value) => jsonEncode(value.map((e) => e.toJson()).toList()),
);

/// 根据 type 过滤字典
List<Dict> getDictsByType(String type) {
  return dictSignal.value.where((e) => e.dictType == type).toList();
}

/// 获取指定 type 和 value 的字典
Dict? getDict(String type, String value) {
  try {
    return dictSignal.value.firstWhere((e) => e.dictType == type && e.value == value);
  } catch (_) {
    return null;
  }
}
