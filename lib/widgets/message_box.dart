import 'package:encryptdecrypt/utilities/input_decoration.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../input_sanitization.dart';
import '../providers/crypto_parameters.dart';

class MessageBox extends StatelessWidget {
  final TextEditingController messageController = TextEditingController();

  MessageBox({super.key, messageController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Your message', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 10),
        TextFormField(
          controller: messageController,
          validator: (value) => InputSanitization.isMessageValid(
            value,
            isBase64Encoded: !context.read<CryptoParams>().getMode,
          ),
          decoration: textFieldDecoration(context, Icons.message, 'Message'),
        ),
      ],
    );
  }
}
