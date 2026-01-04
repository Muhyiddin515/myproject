class User {
  final int id;
  final String name;
  final String email;
  final String password;
  final bool isAdult;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.isAdult,
  });

  /// JSON coming from LOGIN API
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
        id: json['id'],
        name: json['name'],
        email: json['email'],
        password: '',
        isAdult: json['isAdult'] == 1
    );
  }

  /// JSON sent to REGISTER API
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'isAdult': isAdult ? 1 : 0,
    };
  }
}
