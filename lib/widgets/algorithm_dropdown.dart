import 'package:encryptdecrypt/providers/crypto_parameters.dart';
import 'package:encryptdecrypt/utilities/input_decoration.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AlgorithmDropdown extends StatelessWidget {
  const AlgorithmDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Algorithm', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 10),
        DropdownButtonFormField(
          decoration: dropdownDecoration(context),
          onChanged: (String? algorithm) {
            if (algorithm != null) {
              context.read<CryptoParams>().setAlgorithm(algorithm);
            }
          },
          value: context.read<CryptoParams>().getAlgorithm,
          items: const [
            DropdownMenuItem(
              value: 'Caesar',
              child: Text('Caesar'),
            ),
            DropdownMenuItem(
              value: 'Vigenere',
              child: Text('Vigenere'),
            ),
          ],
        ),
      ],
    );
  }
}
