import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../core/services/auth_service.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthService _service;

  AuthViewModel({AuthService? service}) : _service = service ?? AuthService();

  bool isLoading = false;
  String? error;

  bool isPasswordHidden = true;

  bool get isLoggedIn => _service.currentUser != null;

  String get userName =>
      (_service.currentUser?.displayName?.trim().isNotEmpty ?? false)
          ? _service.currentUser!.displayName!
          : "Guest";

  String get userEmail => _service.currentUser?.email ?? "";

  void togglePasswordVisibility() {
    isPasswordHidden = !isPasswordHidden;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      await _service.login(email: email.trim(), password: password);
      return true;
    } on FirebaseAuthException catch (e) {
      error = e.message ?? "Login failed";
      return false;
    } catch (_) {
      error = "Something went wrong";
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register(String name, String email, String password) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      await _service.register(email: email.trim(), password: password);
      await _service.updateDisplayName(name.trim());
      return true;
    } on FirebaseAuthException catch (e) {
      error = e.message ?? "Register failed";
      return false;
    } catch (_) {
      error = "Something went wrong";
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _service.logout();
    notifyListeners();
  }

  bool isConfirmPasswordHidden = true;

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden = !isConfirmPasswordHidden;
    notifyListeners();
  }
}
