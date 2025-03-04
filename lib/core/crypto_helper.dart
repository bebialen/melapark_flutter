import 'package:encrypt/encrypt.dart';

class CryptoHelper {
  final Key key;
  final IV iv;

  CryptoHelper(String keyString, String ivString)
      : key = Key.fromUtf8(keyString),  // Convert key from raw string
        iv = IV.fromUtf8(ivString);     // Convert IV from raw string

  /// Encrypts the given text
  String encrypt(String plainText) {
    final encrypter = Encrypter(AES(key, mode: AESMode.cbc));
    final encrypted = encrypter.encrypt(plainText, iv: iv);
    return encrypted.base64;
  }

  /// Decrypts the received text
  String decrypt(String encryptedText) {
    final encrypter = Encrypter(AES(key, mode: AESMode.cbc));
    final decrypted = encrypter.decrypt64(encryptedText, iv: iv);
    return decrypted;
  }
}
