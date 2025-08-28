import 'package:encryptdecrypt/widgets/caesar_vigenere_form.dart';
import 'package:encryptdecrypt/widgets/history_list.dart';
import 'package:encryptdecrypt/widgets/user_controls.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/historyRecords.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    if (!context.read<HistoryRecords>().isInitialized) {
      context.read<HistoryRecords>().listenHistoryRecords();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      child: Scaffold(
        body: Container(
          color: Theme.of(context).colorScheme.background,
          child: Row(
            children: [
              Expanded(
                flex: 5,
                child: SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: MediaQuery.of(context).size.height,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 30),
                      child: Column(
                        children: [
                          const UserControls(),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Center(
                                child: Text(
                                  'Encrypt Decrypt',
                                  style:
                                      Theme.of(context).textTheme.displayLarge,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal:
                                        MediaQuery.of(context).size.width / 10),
                                child: const Column(
                                  children: [
                                    SizedBox(height: 40),
                                    CaesarVigenereForm(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                color: Theme.of(context).colorScheme.surface,
                width: 1,
                height: MediaQuery.of(context).size.height,
              ),
              const Expanded(
                flex: 3,
                child: HistoryList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
