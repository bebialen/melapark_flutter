import 'package:encrypt/encrypt.dart';

class CryptoHelper {
  final Key key;
  final IV iv;

  CryptoHelper(String keyBase64, String ivBase64)
      : key = Key.fromBase64(keyBase64),
        iv = IV.fromBase64(ivBase64);

  /// Encrypts the given text
  String encrypt(String plainText) {
    final encrypter = Encrypter(AES(key, mode: AESMode.cbc));
    final encrypted = encrypter.encrypt(plainText, iv: iv);
    return encrypted.base64; // Send this to the backend
  }

  /// Decrypts the received text
  String decrypt(String encryptedText) {
    final encrypter = Encrypter(AES(key, mode: AESMode.cbc));
    final decrypted = encrypter.decrypt64(encryptedText, iv: iv);
    return decrypted;
  }
}
