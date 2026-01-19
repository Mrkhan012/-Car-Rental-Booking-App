import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';

class AuthNotifier extends StateNotifier<User?> {
  AuthNotifier() : super(null);

  bool get isLoggedIn => state != null;

  Future<bool> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    // Mock login - accept any non-empty credentials
    if (email.isNotEmpty && password.isNotEmpty) {
      state = User(
        id: '1',
        name: email.split('@').first.toUpperCase(),
        email: email,
      );
      return true;
    }
    return false;
  }

  void logout() {
    state = null;
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, User?>((ref) {
  return AuthNotifier();
});
