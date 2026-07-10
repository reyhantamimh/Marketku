// services/session_manager.dart
import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static const String _keyUserId = 'userId';
  static const String _keyUsername = 'username';
  static const String _keyName = 'name';
  static const String _keyIsLoggedIn = 'isLoggedIn';

  Future<bool> isCurrentUserAdmin() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final username = prefs.getString(_keyUsername);
      return username == 'admin';
    } catch (e) {
      print('Error checking admin status: $e');
      return false;
    }
  }

  Future<void> saveSession({
    required int userId,
    required String username,
    required String name,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyUserId, userId);
    await prefs.setString(_keyUsername, username);
    await prefs.setString(_keyName, name);
    await prefs.setBool(_keyIsLoggedIn, true);
  }

  Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyUserId);
  }

  Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUsername);
  }

  Future<String?> getName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyName);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserId);
    await prefs.remove(_keyUsername);
    await prefs.remove(_keyName);
    await prefs.remove(_keyIsLoggedIn);
  }
}
