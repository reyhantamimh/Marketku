import '../../data/models/user_model.dart';
import 'database_helper.dart';
import 'session_manager.dart';

class AuthService {
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  final SessionManager _sessionManager = SessionManager();

  Future<bool> isLoggedIn() async {
    return await _sessionManager.isLoggedIn();
  }

  Future<User?> login(String username, String password) async {
    try {
      Map<String, dynamic>? userData = await _databaseHelper.loginUser(
        username,
        password,
      );

      if (userData != null) {
        User user = User.fromMap(userData);

        await _sessionManager.saveSession(
          userId: user.id!,
          username: user.username,
          name: user.name,
        );

        return user;
      }
      return null;
    } catch (e) {
      throw Exception('Login failed: ${e.toString()}');
    }
  }

  Future<bool> register(String username, String password, String name) async {
    try {
      bool usernameExists = await _databaseHelper.isUsernameExists(username);

      if (usernameExists) {
        throw Exception('Username already exists');
      }

      int userId = await _databaseHelper.registerUser(username, password, name);
      return userId > 0;
    } catch (e) {
      throw Exception('Registration failed: ${e.toString()}');
    }
  }

  Future<void> logout() async {
    await _sessionManager.clearSession();
  }
}