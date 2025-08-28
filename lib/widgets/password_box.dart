import 'package:encryptdecrypt/utilities/input_decoration.dart';
import 'package:flutter/material.dart';

import '../input_sanitization.dart';

class PasswordBox extends StatelessWidget {
  final TextEditingController passwordController = TextEditingController();

  PasswordBox({super.key, passwordController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Password', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 10),
        TextFormField(
          controller: passwordController,
          autofillHints: const [AutofillHints.newPassword],
          obscureText: true,
          decoration: textFieldDecoration(context, Icons.lock, 'Password'),
          validator: (value) => InputSanitization.isPasswordValid(value),
        ),
      ],
    );
  }
}
