import '../models/user.dart';

class UserStore {
  UserStore._();
  static final instance = UserStore._();

  final List<User> _users = [];

  bool emailExists(String email) {
    return _users.any((u) => u.email.toLowerCase() == email.toLowerCase());
  }

  void add(User user) {
    _users.add(user);
  }

  User? authenticate(String email, String password) {
    try {
      return _users.firstWhere(
            (u) =>
        u.email.toLowerCase() == email.toLowerCase() &&
            u.password == password,
      );
    } catch (_) {
      return null;
    }
  }
}
