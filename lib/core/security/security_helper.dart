import 'dart:convert';
import 'package:crypto/crypto.dart';

class SecurityHelper {
  // Enkripsi password sebelum disimpan ke SQLite
  static String hashPassword(String password) {
    var bytes = utf8.encode(password); // konversi string ke bytes
    var digest = sha256.convert(bytes); // hashing
    return digest.toString();
  }
}