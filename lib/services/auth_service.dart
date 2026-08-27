import 'package:flutter/foundation.dart';

import '../models/user_model.dart';

class AuthService extends ChangeNotifier {
  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  Future<void> login({required String email, required String password}) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _currentUser = UserModel(
      id: 'user-1',
      name: email.split('@').first,
      email: email,
    );
    notifyListeners();
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _currentUser = UserModel(id: 'user-1', name: name, email: email);
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
