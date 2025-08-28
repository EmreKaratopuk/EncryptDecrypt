import 'package:encryptdecrypt/providers/crypto_parameters.dart';
import 'package:encryptdecrypt/providers/db.dart';
import 'package:encryptdecrypt/services/enigma.dart';
import 'package:encryptdecrypt/widgets/algorithm_dropdown.dart';
import 'package:encryptdecrypt/widgets/key_box.dart';
import 'package:encryptdecrypt/widgets/message_box.dart';
import 'package:encryptdecrypt/widgets/mode_dropdown.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../providers/auth.dart';

class CaesarVigenereForm extends StatefulWidget {
  const CaesarVigenereForm({super.key});

  @override
  State<CaesarVigenereForm> createState() => _CaesarVigenereFormState();
}

class _CaesarVigenereFormState extends State<CaesarVigenereForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  AlgorithmDropdown algorithmDropdown = const AlgorithmDropdown();
  MessageBox messageBox = MessageBox();
  KeyBox keyBox = KeyBox();
  ModeDropDown modeBox = const ModeDropDown();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          messageBox,
          const SizedBox(height: 20),
          keyBox,
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: algorithmDropdown),
              const SizedBox(width: 20),
              Expanded(child: modeBox),
            ],
          ),
          const SizedBox(height: 45),
          SizedBox(
            width: double.infinity,
            height: 45,
            child: ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  {
                    String cipherKey = keyBox.cipherKeyController.text;
                    String algorithm =
                        context.read<CryptoParams>().getAlgorithm;
                    bool mode = context.read<CryptoParams>().getMode;
                    Uint8List byteKey;

                    if (algorithm == 'Caesar') {
                      byteKey = Uint8List.fromList([int.parse(cipherKey)]);
                    } else {
                      byteKey = Uint8List.fromList(cipherKey.codeUnits);
                    }

                    String result = Enigma.encodeDecode(
                      messageBox.messageController.text,
                      byteKey,
                      mode,
                    );
                    context.read<CryptoParams>().setOperationResult(result);

                    String stringMode = mode ? 'Encrypt' : 'Decrypt';
                    FirebaseDB.addHistoryRecord(
                      Auth.getCurrentUser()!.uid,
                      messageBox.messageController.text,
                      cipherKey,
                      result,
                      algorithm,
                      stringMode,
                    );
                  }
                }
              },
              child: Text(
                'Submit',
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ),
          ),
          const SizedBox(height: 50),
          Text(
            context.watch<CryptoParams>().getOperationResult,
            style: const TextStyle(fontSize: 20, color: Colors.lightBlue),
          ),
        ],
      ),
    );
  }
}
