import '../database/db_helper.dart';
import '../models/expense_model.dart';

class ExpenseService {
  static Future<void> add({
    required String date,
    required String title,
    required int amount,
    String note = '',
  }) async {
    final db = await DBHelper.db;
    await db.insert('expenses', {
      'date': date,
      'title': title,
      'amount': amount,
      'note': note,
    });
  }

  static Future<List<ExpenseModel>> byDate(String date) async {
    final db = await DBHelper.db;
    final res = await db.query(
      'expenses',
      where: 'date = ?',
      whereArgs: [date],
      orderBy: 'id DESC',
    );
    return res.map((e) => ExpenseModel.fromMap(e)).toList();
  }

  static int total(List<ExpenseModel> data) {
    return data.fold(0, (sum, e) => sum + e.amount);
  }
}