import 'package:encryptdecrypt/utilities/input_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../input_sanitization.dart';
import '../providers/crypto_parameters.dart';

class KeyBox extends StatelessWidget {
  final TextEditingController cipherKeyController = TextEditingController();

  KeyBox({super.key, cipherKeyController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Key', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 10),
        TextFormField(
          controller: cipherKeyController,
          inputFormatters:
              context.watch<CryptoParams>().getAlgorithm == 'Caesar'
                  ? [FilteringTextInputFormatter.digitsOnly]
                  : [],
          validator: (value) {
            if (context.read<CryptoParams>().getAlgorithm == 'Caesar') {
              return InputSanitization.isCaesarKeyValid(value);
            } else {
              return InputSanitization.isVigenereKeyValid(value);
            }
          },
          decoration:
              textFieldDecoration(context, Icons.vpn_key, 'Encryption Key'),
        ),
      ],
    );
  }
}
