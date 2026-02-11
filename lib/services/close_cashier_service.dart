import 'package:intl/intl.dart';
import '../database/db_helper.dart';

class CloseCashierService {
  static Future<Map<String, int>> getTodaySummary() async {
    final db = await DBHelper.db;
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    final trx = await db.rawQuery(
      'SELECT COUNT(*) total, SUM(total) income FROM transactions WHERE date=?',
      [today],
    );

    final exp = await db.rawQuery(
      'SELECT SUM(amount) expense FROM expenses WHERE date=?',
      [today],
    );

    return {
      'transaction': (trx.first['total'] ?? 0) as int,
      'income': (trx.first['income'] ?? 0) as int,
      'expense': (exp.first['expense'] ?? 0) as int,
    };
  }

  static Future<void> closeToday() async {
    final db = await DBHelper.db;
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    final summary = await getTodaySummary();

    await db.insert('cashier_closings', {
      'date': today,
      'total_transaction': summary['transaction'],
      'total_income': summary['income'],
      'total_expense': summary['expense'],
      'closed_at': DateTime.now().toIso8601String(),
    });
  }
}