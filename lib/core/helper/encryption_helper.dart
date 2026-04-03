// import 'dart:convert';
//
// import 'package:encrypt/encrypt.dart' as encrypt;
// import 'package:reckit_flutter_task/core/config/constants.dart';
// import 'package:reckit_flutter_task/core/config/logs.dart';
//
// class EncryptionModes {
//   static const cbc = 'AESMode.cbc';
//   static const cfb64 = 'AESMode.cfb64';
//   static const ctr = 'AESMode.ctr';
//   static const ecb = 'AESMode.ecb';
//   static const ofb64Gctr = 'AESMode.ofb64Gctr';
//   static const ofb64 = 'AESMode.ofb64';
//   static const sic = 'AESMode.sic';
//   static const padding = 'PKCS7';
//   static const aesPadding = 'PKCS7';
// }
//
// class EncryptionHelper {
//   static final _key = encrypt.Key.fromUtf8(
//     AppConstants.encryptionSecretKy,
//   ); // Must be 32 bytes long
//
//   // Encrypts the given data with a random IV
//   static String encryptData(Map<String, dynamic> data) {
//     try {
//       final iv = encrypt.IV.fromSecureRandom(16); // Generate a random IV
//       final encryptor = encrypt.Encrypter(
//         encrypt.AES(_key, mode: encrypt.AESMode.cbc),
//       );
//       final jsonString = jsonEncode(data);
//       final encrypted = encryptor.encrypt(jsonString, iv: iv);
//
//       // Prepend the IV to the encrypted data (base64 encode both)
//       return iv.base64 + encrypted.base64;
//     } on Exception catch (e) {
//       logPrint('Error encrypting data: $e');
//       throw Exception('Invalid QR code encryption.');
//     }
//   }
//
//   // Decrypts the given encrypted string
//   static Map<String, dynamic> decryptData(String encryptedData) {
//     try {
//       // Extract the IV from the first 24 characters (IV is 16 bytes, base64-encoded = 24 chars)
//       final iv = encrypt.IV.fromBase64(encryptedData.substring(0, 24));
//       final encrypted = encryptedData.substring(
//         24,
//       ); // The rest is the encrypted data
//
//       final encryptor = encrypt.Encrypter(
//         encrypt.AES(_key, mode: encrypt.AESMode.cbc),
//       );
//
//       logPrint('Extracted IV: ${encryptedData.substring(0, 24)}');
//
//       final decrypted = encryptor.decrypt64(encrypted, iv: iv);
//       return jsonDecode(decrypted) as Map<String, dynamic>;
//     } on Exception catch (e) {
//       logPrint('Error decrypting data: $e');
//       throw Exception('Invalid QR code encryption.');
//     }
//   }
// }
