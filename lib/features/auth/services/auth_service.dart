import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/database/database_helper.dart';
import '../../../core/security/security_helper.dart';

class AuthService {
  final _storage = const FlutterSecureStorage();
  final _db = DatabaseHelper.instance;

  // REGISTER: Simpan ke SQLite dengan password ter-hash
  Future<bool> register(String username, String password) async {
    final db = await _db.database;
    String hashedPassword = SecurityHelper.hashPassword(password);
    
    try {
      await db.insert('users', {
        'username': username,
        'password_hash': hashedPassword,
      });
      return true;
    } catch (e) {
      return false; // Gagal jika username sudah ada (Unique constraint)
    }
  }

  // LOGIN: Cek kecocokan hash di SQLite
  Future<bool> login(String username, String password) async {
    final db = await _db.database;
    String hashedPassword = SecurityHelper.hashPassword(password);

    final List<Map<String, dynamic>> maps = await db.query(
      'users',
      where: 'username = ? AND password_hash = ?',
      whereArgs: [username, hashedPassword],
    );

    if (maps.isNotEmpty) {
      await saveSession(username);
      return true;
    }
    return false;
  }

  // SESSION MANAGEMENT
  Future<void> saveSession(String username) async {
    await _storage.write(key: 'user_session', value: username);
  }

  Future<String?> getSession() async {
    return await _storage.read(key: 'user_session');
  }

  Future<void> logout() async {
    await _storage.delete(key: 'user_session');
  }
}