import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:crypto/crypto.dart';

import 'db.dart';

class Auth {
  static late final FirebaseAuth _auth;

  static void initializeFirebaseAuth(FirebaseApp app) {
    _auth = FirebaseAuth.instanceFor(app: app);
  }

  static User? getCurrentUser() => _auth.currentUser;

  static Stream<User?> authStateChanges() {
    return _auth.authStateChanges();
  }

  static Future<String> signUpWithEmail(
      String username, String email, String password) async {
    try {
      List<int> input = utf8.encode(password);
      String encryptedPassword = sha256.convert(input).toString();

      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: encryptedPassword,
      );

      await _auth.currentUser!.updateDisplayName(username);
      return 'success';
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return 'The password must be at least 6 characters long';
      } else if (e.code == 'email-already-in-use') {
        return 'Email address is already in use';
      } else if (e.code == 'invalid-email') {
        return 'Invalid email address';
      } else {
        return e.message ?? e.code;
      }
    }
  }

  static Future<void> createUser() async {
    await FirebaseDB.createUser(_auth.currentUser!.uid);
  }

  static Future<String> signInWithEmail(String email, String password) async {
    List<int> input = utf8.encode(password);
    String encryptedPassword = sha256.convert(input).toString();
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: encryptedPassword,
      );

      return 'success';
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        return 'Wrong password';
      } else if (e.code == 'invalid-login-credentials') {
        return 'Wrong email address or password';
      } else if (e.code == 'user-disabled') {
        return 'User has been disabled';
      } else if (e.code == 'invalid-email') {
        return 'Invalid email address';
      } else {
        return e.message ?? e.code;
      }
    }
  }

  static Future<void> signOut() async {
    await _auth.signOut();
  }
}
