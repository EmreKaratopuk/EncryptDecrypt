import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

import 'auth.dart';

class FirebaseDB {
  static late final FirebaseFirestore _firestore;

  static void initializeFirebaseFirestore(FirebaseApp app) {
    _firestore = FirebaseFirestore.instanceFor(app: app);
  }

  static Future<void> createUser(String uid) async {
    CollectionReference user = _firestore.collection('userData');

    await user.doc(uid).set({
      'isAdmin': false,
    });

    Map<String, dynamic> emptyMap = {};
    await user
        .doc(uid)
        .collection('history')
        .doc('encryptDecrypt')
        .set(emptyMap);
  }

  static Future<bool> isUserNew(String uid) async {
    CollectionReference users = _firestore.collection('userData');
    DocumentSnapshot userData = await users.doc(uid).get();

    if (!userData.exists) return true;
    try {
      return userData.get('isAdmin') == null;
    } catch (e) {
      return true;
    }
  }

  static Future<bool> isUserAdmin(String uid) async {
    CollectionReference users = _firestore.collection('userData');
    DocumentSnapshot userData = await users.doc(uid).get();

    return userData.get('isAdmin');
  }

  static Future<void> addHistoryRecord(String uid, String message, String key,
      String result, String algorithm, String mode) async {
    CollectionReference user = _firestore.collection('userData');
    DocumentReference historyDocument =
        user.doc(uid).collection('history').doc('encryptDecrypt');

    String mapKey = sanitizeMapKey(DateTime.now().toUtc().toString());
    Map<String, Map<String, dynamic>> data = {
      mapKey: {
        'createdOn': DateTime.now().toUtc(),
        'algorithm': algorithm,
        'mode': mode,
        'message': message,
        'key': key,
        'result': result
      },
    };

    historyDocument.update(data);
  }

  static String sanitizeMapKey(String key) {
    return key.replaceAll('.', '-');
  }

  static Stream<DocumentSnapshot<Map<String, dynamic>>> getHistoryRecords() {
    String? currentUserUid = Auth.getCurrentUser()!.uid;
    DocumentReference<Map<String, dynamic>> historyDocument = _firestore
        .collection('userData')
        .doc(currentUserUid)
        .collection('history')
        .doc('encryptDecrypt');

    return historyDocument.snapshots();
  }
}
