import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/crypto_parameters.dart';
import '../utilities/input_decoration.dart';

class ModeDropDown extends StatelessWidget {
  const ModeDropDown({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Mode', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 10),
        DropdownButtonFormField(
          decoration: dropdownDecoration(context),
          onChanged: (bool? mode) {
            if (mode != null) {
              context.read<CryptoParams>().setMode(mode);
            }
          },
          value: context.read<CryptoParams>().getMode,
          items: const [
            DropdownMenuItem(
              value: true,
              child: Text('Encrypt'),
            ),
            DropdownMenuItem(
              value: false,
              child: Text('Decrypt'),
            ),
          ],
        ),
      ],
    );
  }
}
