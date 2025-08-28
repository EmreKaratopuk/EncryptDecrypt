import 'package:flutter/material.dart';

import '../input_sanitization.dart';
import '../utilities/input_decoration.dart';

class UsernameBox extends StatelessWidget {
  final TextEditingController usernameController = TextEditingController();

  UsernameBox({super.key, usernameController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'User Name',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: usernameController,
          autofillHints: const [AutofillHints.username],
          enableSuggestions: true,
          decoration: textFieldDecoration(context, Icons.person, 'User Name'),
          validator: (value) => InputSanitization.isUsernameValid(value),
        ),
      ],
    );
  }
}
