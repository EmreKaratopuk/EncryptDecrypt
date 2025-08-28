import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:encryptdecrypt/providers/db.dart';
import 'package:flutter/material.dart';

class HistoryRecords extends ChangeNotifier {
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>?
      _historyRecordsStream;
  Map<String, dynamic>? _historyRecords;

  Map<String, dynamic>? get getHistoryRecords => _historyRecords;
  bool get isInitialized => _historyRecordsStream != null;

  void listenHistoryRecords() {
    _historyRecordsStream = FirebaseDB.getHistoryRecords()
        .listen((DocumentSnapshot<Map<String, dynamic>> snapshot) {
      Map<String, dynamic>? data = snapshot.data();
      List<MapEntry<String, dynamic>>? sortedData = data?.entries.toList()
        ?..sort(((a, b) => a.key.compareTo(b.key)));

      if (sortedData != null) {
        data = Map.fromEntries(sortedData.reversed);
      }
      _historyRecords = data;
      notifyListeners();
    });
  }

  Future<void> cancel() async {
    await _historyRecordsStream?.cancel();
    _historyRecords = null;
    _historyRecordsStream = null;
  }
}
