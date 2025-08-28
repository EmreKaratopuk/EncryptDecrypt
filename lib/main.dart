import 'package:encryptdecrypt/providers/crypto_parameters.dart';
import 'package:encryptdecrypt/providers/firebase.dart';
import 'package:encryptdecrypt/providers/historyRecords.dart';
import 'package:encryptdecrypt/providers/router_generator.dart';
import 'package:encryptdecrypt/utilities/appTheme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CoreFirebaseService.initializeFirebaseApp();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CryptoParams()),
        ChangeNotifierProvider(create: (_) => HistoryRecords()),
      ],
      child: EncryptDecrypt(),
    ),
  );
}

class EncryptDecrypt extends StatelessWidget {
  EncryptDecrypt({super.key});

  final GoRouter _router = routerGenerator();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'EncryptDecrypt',
      debugShowCheckedModeBanner: false,
      routeInformationParser: _router.routeInformationParser,
      routerDelegate: _router.routerDelegate,
      routeInformationProvider: _router.routeInformationProvider,
      backButtonDispatcher: backButtonDispatcher(context),
      theme: appTheme(),
    );
  }
}
