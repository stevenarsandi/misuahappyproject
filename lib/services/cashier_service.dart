import '../database/db_helper.dart';

class CashierService {
  static Future<bool> isClosed(String date) async {
    final db = await DBHelper.db;
    final res = await db.query(
      'cashier_closings',
      where: 'date = ?',
      whereArgs: [date],
    );
    return res.isNotEmpty;
  }

  static Future<void> close({
    required String date,
    required int totalTransaction,
    required int totalIncome,
  }) async {
    final db = await DBHelper.db;

    await db.insert('cashier_closings', {
      'date': date,
      'total_transaction': totalTransaction,
      'total_income': totalIncome,
      'closed_at': DateTime.now().toIso8601String(),
    });
  }
}