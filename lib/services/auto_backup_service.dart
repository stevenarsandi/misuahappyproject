import 'package:intl/intl.dart';
import '../database/db_helper.dart';
import 'backup_service.dart';

class AutoBackupService {
  static Future<void> runIfNeeded() async {
    final db = await DBHelper.db;

    await db.execute('''
      CREATE TABLE IF NOT EXISTS backup_log (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        month TEXT
      )
    ''');

    final month = DateFormat('yyyy-MM').format(DateTime.now());

    final res = await db.query(
      'backup_log',
      where: 'month=?',
      whereArgs: [month],
    );

    if (res.isEmpty) {
      await BackupService.backupNow();
      await db.insert('backup_log', {'month': month});
    }
  }
}