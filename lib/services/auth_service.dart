import 'package:myapp/models/user_model.dart';

class AuthService {
  static UserModel? _currentUser;

  static UserModel? get currentUser => _currentUser;

  static Future<bool> login(String email, String password) async {
    // Hardcoded user for demonstration purposes
    if (email == 'test@example.com' && password == 'password') {
      _currentUser = UserModel(
        id: '1',
        name: 'Test User',
        email: email,
        role: 'admin',
      );
      return true;
    }
    return false;
  }

  static void logout() {
    _currentUser = null;
  }

  static bool hasRole(List<String> roles) {
    if (_currentUser == null) {
      return false;
    }
    return roles.contains(_currentUser!.role);
  }
}
