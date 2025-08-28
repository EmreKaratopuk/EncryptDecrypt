import 'dart:convert';

class InputSanitization {
  static String? isEmailValid(String? email) {
    // Email validation regex pattern
    if (email == null || email.isEmpty || email.trim().isEmpty) {
      return 'Email cannot be empty';
    }
    if (email.length > 100) {
      return 'Email address must be less than 100 characters long';
    }
    final emailPattern = RegExp(
        r"^[a-z0-9!#$%&'*+=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$");

    if (emailPattern.hasMatch(email)) {
      return null;
    }

    return 'Please enter a valid email';
  }

  static String? isUsernameValid(String? username) {
    // Username validation regex pattern
    if (username == null || username.isEmpty || username.trim().isEmpty) {
      return 'Username cannot be empty';
    }
    if (username.length < 3 || username.length > 16) {
      return 'Username must be 3-16 characters long';
    }
    final usernamePattern = RegExp(r"^[a-zA-Z0-9 _-]*$");

    if (usernamePattern.hasMatch(username)) {
      return null;
    }

    return 'Username can only contain alphanumeric characters, spaces, underscores, and hyphens';
  }

  static String? isPasswordValid(String? password) {
    // Password validation regex pattern
    if (password == null || password.isEmpty || password.trim().isEmpty) {
      return 'Password cannot be empty';
    }
    if (password.length > 100) {
      return 'Password must be less than 100 characters long';
    }
    if (password.length < 6) {
      return 'Password must be at least 6 characters long';
    }

    return null;
  }

  static String? isMessageValid(String? message, {isBase64Encoded = false}) {
    // Message validation regex pattern
    if (message == null || message.isEmpty || message.trim().isEmpty) {
      return 'Message cannot be empty';
    }
    if (message.length > 1000) {
      return 'Message must be less than 1000 characters long';
    }
    if (isBase64Encoded) {
      try {
        base64Decode(message);
      } catch (e) {
        return 'Message must be a valid base64 string for successful decoding';
      }
    }

    return null;
  }

  static String? isCaesarKeyValid(String? key) {
    // Key validation regex pattern
    if (key == null || key.isEmpty || key.trim().isEmpty) {
      return 'Key cannot be empty';
    }
    if (key.length > 1000) {
      return 'Key must be less than 1000 characters long';
    }

    int? numericalKey = int.tryParse(key);
    if (numericalKey == null) {
      return 'Key must be a number';
    }

    return null;
  }

  static String? isVigenereKeyValid(String? key) {
    // Key validation regex pattern
    if (key == null || key.isEmpty || key.trim().isEmpty) {
      return 'Key cannot be empty';
    }
    if (key.length > 1000) {
      return 'Key must be less than 1000 characters long';
    }

    return null;
  }
}
