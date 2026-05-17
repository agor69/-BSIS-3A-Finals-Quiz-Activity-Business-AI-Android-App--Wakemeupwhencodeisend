import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // 🔐 LOGIN
  Future<User?> login(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return result.user;
    } catch (e) {
      throw Exception("Login failed: $e");
    }
  }

  // 🧾 REGISTER (optional but good for defense)
  Future<User?> register(String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      return result.user;
    } catch (e) {
      throw Exception("Registration failed: $e");
    }
  }

  // 🚪 LOGOUT
  Future<void> logout() async {
    await _auth.signOut();
  }

  // 👤 CURRENT USER
  User? getCurrentUser() {
    return _auth.currentUser;
  }

  // 🔁 AUTH STREAM (useful for navigation control)
  Stream<User?> authState() {
    return _auth.authStateChanges();
  }
}
