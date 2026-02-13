class UserInfo {
  final String name;
  final String email;

  UserInfo({required this.name, required this.email});

  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(name: json['name'] as String, email: json['email'] as String);
  }

  Map<String, dynamic> toJson() => {'name': name, 'email': email};

  @override
  String toString() => 'UserInfo(name: $name, email: $email)';
}
