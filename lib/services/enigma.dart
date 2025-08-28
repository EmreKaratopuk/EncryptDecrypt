import 'dart:typed_data';
import 'dart:convert';

class Enigma {
  static String encodeDecode(String message, Uint8List key, bool encode) {
    List<int> byteMessage;
    if (encode) {
      byteMessage = utf8.encode(message);
    } else {
      byteMessage = base64Decode(message);
    }

    int multiplier = encode ? 1 : -1;
    for (int i = 0; i < byteMessage.length; i++) {
      byteMessage[i] =
          (byteMessage[i] + key[i % key.length] * multiplier) % 256;
    }

    String converted;
    if (encode) {
      converted = base64.encode(byteMessage);
    } else {
      converted = utf8.decode(byteMessage, allowMalformed: true);
    }
    return converted;
  }
}
