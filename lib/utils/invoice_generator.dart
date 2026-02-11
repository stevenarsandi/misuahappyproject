import 'package:intl/intl.dart';
import '../database/db_helper.dart';

class InvoiceGenerator {
  static Future<String> generate() async {
    final db = await DBHelper.db;

    final now = DateTime.now();
    final year = DateFormat('yy').format(now);
    final week = _weekNumber(now).toString().padLeft(2, '0');

    final result = await db.rawQuery('''
      SELECT COUNT(*) as total 
      FROM transactions 
      WHERE invoice LIKE 'M-$year-$week-%'
    ''');

    final count = (result.first['total'] as int) + 1;
    final number = count.toString().padLeft(3, '0');

    return 'M-$year-$week-$number';
  }

  static int _weekNumber(DateTime date) {
    final firstDay = DateTime(date.year, 1, 1);
    return ((date.difference(firstDay).inDays) / 7).floor() + 1;
  }
}
