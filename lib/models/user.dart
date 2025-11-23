class User {
  final String name;
  final String email;
  final String phone;
  final String password;
  final bool isLebanese;

  User({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.isLebanese,
  });
}

final List<User> users = [
  User(
    name: 'Mehyldin',
    email: 'mehyldin@example.com',
    phone: '00000000',
    password: '1234',
    isLebanese: true,
  ),
  User(
    name: 'Hadi',
    email: 'hadi@example.com',
    phone: '00000000',
    password: '1234',
    isLebanese: true,
  ),
];

bool emailExists(String email) {
  return users.any(
        (u) => u.email.toLowerCase() == email.toLowerCase(),
  );
}

void addUser(User user) {
  users.add(user);
}

User? authenticate(String email, String password) {
  try {
    return users.firstWhere(
          (u) =>
      u.email.toLowerCase() == email.toLowerCase() &&
          u.password == password,
    );
  } catch (_) {
    return null;
  }
}
