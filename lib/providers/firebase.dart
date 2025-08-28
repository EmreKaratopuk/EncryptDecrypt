import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';

import '../firebase_options.dart';
import 'auth.dart';
import 'db.dart';

class CoreFirebaseService {
  static late final FirebaseApp _app;

  static Future<void> initializeFirebaseApp() async {
    _app = await Firebase.initializeApp(
      name: 'EncryptDecrypt',
      options: DefaultFirebaseOptions.currentPlatform,
    );

    await FirebaseAppCheck.instanceFor(app: _app).activate(
      webProvider:
          ReCaptchaV3Provider('6LdksRIpAAAAAGVwwSa9B8P02BT7cBHvpEL1jFcI'),
    );

    Auth.initializeFirebaseAuth(_app);
    FirebaseDB.initializeFirebaseFirestore(_app);
  }
}
