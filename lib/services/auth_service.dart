import '../models/user.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  User? _currentUser;

  User? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;

  Future<bool> signIn(String username, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Dummy validation - accept any username/password for demo
    if (username.isNotEmpty && username.length >= 3 && password.isNotEmpty) {
      _currentUser = User(
        id: '1',
        name: username, // Use username as name
        email: '$username@demo.com', // Generate email from username for demo
      );
      return true;
    }
    return false;
  }

  Future<bool> signUp(String name, String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Dummy validation - accept any valid input for demo
    if (name.isNotEmpty && email.isNotEmpty && password.isNotEmpty) {
      _currentUser = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
      );
      return true;
    }
    return false;
  }

  void signOut() {
    _currentUser = null;
  }
}

