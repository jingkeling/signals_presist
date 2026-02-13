/// 示例：字典数据模型
class Dict {
  final String dictType;
  final String label;
  final String value;

  Dict({required this.dictType, required this.label, required this.value});

  factory Dict.fromJson(Map<String, dynamic> json) {
    return Dict(dictType: json['dictType'] as String, label: json['label'] as String, value: json['value'] as String);
  }

  Map<String, dynamic> toJson() => {'dictType': dictType, 'label': label, 'value': value};

  @override
  String toString() => 'Dict(type: $dictType, label: $label, value: $value)';
}
