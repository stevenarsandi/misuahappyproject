import '../database/db_helper.dart';

class AuthService {

  /// 🔐 LOGIN
  static Future<bool> login(String user, String pass) async {
    final db = await DBHelper.db;

    // pastikan user default ada
    await _ensureDefaultUser();

    final res = await db.query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [user, pass],
      limit: 1,
    );

    if (res.isNotEmpty) {
      await db.delete('session');

      await db.insert('session', {
        'id': 1,
        'user_id': res.first['id'],
      });

      return true;
    }

    return false;
  }

  /// 👤 USER YANG SEDANG LOGIN
  static Future<Map<String, dynamic>?> currentUser() async {
    final db = await DBHelper.db;

    final session = await db.query(
      'session',
      where: 'id = 1',
      limit: 1,
    );

    if (session.isEmpty) return null;

    final user = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [session.first['user_id']],
      limit: 1,
    );

    return user.isNotEmpty ? user.first : null;
  }

  /// 🚪 LOGOUT
  static Future<void> logout() async {
    final db = await DBHelper.db;
    await db.delete('session');
  }

  /// 🧱 USER DEFAULT (ADMIN)
  static Future<void> _ensureDefaultUser() async {
    final db = await DBHelper.db;

    final existing = await db.query(
      'users',
      where: 'username = ?',
      whereArgs: ['admin'],
      limit: 1,
    );

    if (existing.isEmpty) {
      await db.insert('users', {
        'username': 'admin',
        'password': 'admin123',
        'role': 'admin',
      });
    }
  }
}