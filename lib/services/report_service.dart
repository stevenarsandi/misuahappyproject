// import '../database/db_helper.dart';
// import '../models/transaction_model.dart';

// class ReportService {
//   static Future<List<TransactionModel>> byDate(String date) async {
//     final db = await DBHelper.db;
//     final res = await db.query(
//       'transactions',
//       where: 'date = ?',
//       whereArgs: [date],
//       orderBy: 'id DESC',
//     );

//     return res.map((e) => TransactionModel.fromMap(e)).toList();
//   }

//   static int totalIncome(List<TransactionModel> data) {
//     return data.fold(0, (sum, e) => sum + e.total);
//   }
// }