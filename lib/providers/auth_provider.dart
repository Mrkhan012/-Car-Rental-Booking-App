import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';
import '../services/local_storage_service.dart';

class AuthNotifier extends StateNotifier<User?> {
  AuthNotifier() : super(null) {
    _loadSavedUser();
  }

  bool get isLoggedIn => state != null;

  // Load user from local storage on app start
  void _loadSavedUser() {
    if (LocalStorageService.isLoggedIn()) {
      state = LocalStorageService.getUser();
    }
  }

  // Login with email and password
  Future<Map<String, dynamic>> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    if (email.isEmpty || password.isEmpty) {
      return {'success': false, 'message': 'Please fill all fields'};
    }

    // Check if user exists in local storage
    final user = LocalStorageService.validateLogin(email, password);

    if (user != null) {
      state = user;
      await LocalStorageService.saveUser(user);
      return {'success': true, 'message': 'Login successful'};
    }

    // For demo: if no registered users, allow any valid login
    final registeredUsers = LocalStorageService.getRegisteredUsers();
    if (registeredUsers.isEmpty && password.length >= 4) {
      final newUser = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _formatName(email.split('@').first),
        email: email,
      );
      state = newUser;
      await LocalStorageService.saveUser(newUser);
      return {'success': true, 'message': 'Login successful'};
    }

    return {'success': false, 'message': 'Invalid email or password'};
  }

  // Register new user
  Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
  ) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      return {'success': false, 'message': 'Please fill all fields'};
    }

    if (password.length < 6) {
      return {'success': false, 'message': 'Password must be at least 6 characters'};
    }

    // Check if email already exists
    if (LocalStorageService.emailExists(email)) {
      return {'success': false, 'message': 'Email already registered'};
    }

    // Register user
    final success = await LocalStorageService.registerUser(name, email, password);

    if (success) {
      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
      );
      state = user;
      await LocalStorageService.saveUser(user);
      return {'success': true, 'message': 'Registration successful'};
    }

    return {'success': false, 'message': 'Registration failed'};
  }

  // Logout
  Future<void> logout() async {
    await LocalStorageService.clearUser();
    state = null;
  }

  // Format name from email
  String _formatName(String name) {
    if (name.isEmpty) return 'User';
    return name[0].toUpperCase() + name.substring(1).toLowerCase();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, User?>((ref) {
  return AuthNotifier();
});
