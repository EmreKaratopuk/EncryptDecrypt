import 'package:flutter/cupertino.dart';

class CryptoParams extends ChangeNotifier {
  String _algorithm = 'Caesar';
  bool _mode = true;
  String _operationResult = '';

  String get getAlgorithm => _algorithm;
  bool get getMode => _mode;
  String get getOperationResult => _operationResult;

  void setAlgorithm(String algorithm) {
    _algorithm = algorithm;
    notifyListeners();
  }

  void setMode(bool mode) {
    _mode = mode;
    notifyListeners();
  }

  void setOperationResult(String operationResult) {
    _operationResult = operationResult;
    notifyListeners();
  }

  void reset() {
    _algorithm = 'Caesar';
    _mode = true;
    _operationResult = '';
  }
}
