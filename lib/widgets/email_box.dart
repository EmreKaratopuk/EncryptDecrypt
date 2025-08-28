import 'package:encryptdecrypt/utilities/input_decoration.dart';
import 'package:flutter/material.dart';

import '../input_sanitization.dart';

class EmailBox extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();

  EmailBox({super.key, emailController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Email', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 10),
        TextFormField(
          controller: emailController,
          enableSuggestions: true,
          autofillHints: const [AutofillHints.email],
          keyboardType: TextInputType.emailAddress,
          decoration: textFieldDecoration(context, Icons.email, 'Email'),
          validator: (value) => InputSanitization.isEmailValid(value),
        ),
      ],
    );
  }
}
