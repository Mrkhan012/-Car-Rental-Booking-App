import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class LocalStorageService {
  static const String _userKey = 'current_user';
  static const String _usersKey = 'registered_users';
  static const String _isLoggedInKey = 'is_logged_in';

  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Save current logged in user
  static Future<bool> saveUser(User user) async {
    final userJson = jsonEncode({
      'id': user.id,
      'name': user.name,
      'email': user.email,
    });
    await _prefs?.setBool(_isLoggedInKey, true);
    return await _prefs?.setString(_userKey, userJson) ?? false;
  }

  // Get current logged in user
  static User? getUser() {
    final userJson = _prefs?.getString(_userKey);
    if (userJson == null) return null;

    final userData = jsonDecode(userJson);
    return User(
      id: userData['id'],
      name: userData['name'],
      email: userData['email'],
    );
  }

  // Check if user is logged in
  static bool isLoggedIn() {
    return _prefs?.getBool(_isLoggedInKey) ?? false;
  }

  // Clear user session (logout)
  static Future<void> clearUser() async {
    await _prefs?.remove(_userKey);
    await _prefs?.setBool(_isLoggedInKey, false);
  }

  // Register a new user
  static Future<bool> registerUser(String name, String email, String password) async {
    final users = getRegisteredUsers();

    // Check if email already exists
    if (users.any((u) => u['email'] == email)) {
      return false;
    }

    users.add({
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'name': name,
      'email': email,
      'password': password,
    });

    return await _prefs?.setString(_usersKey, jsonEncode(users)) ?? false;
  }

  // Get all registered users
  static List<Map<String, dynamic>> getRegisteredUsers() {
    final usersJson = _prefs?.getString(_usersKey);
    if (usersJson == null) return [];

    final List<dynamic> decoded = jsonDecode(usersJson);
    return decoded.cast<Map<String, dynamic>>();
  }

  // Validate login credentials
  static User? validateLogin(String email, String password) {
    final users = getRegisteredUsers();

    for (final user in users) {
      if (user['email'] == email && user['password'] == password) {
        return User(
          id: user['id'],
          name: user['name'],
          email: user['email'],
        );
      }
    }
    return null;
  }

  // Check if email exists
  static bool emailExists(String email) {
    final users = getRegisteredUsers();
    return users.any((u) => u['email'] == email);
  }
}
