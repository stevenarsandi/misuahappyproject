// import 'report_service.dart';
// import 'expense_service.dart';

// class FinanceService {
//   static Future<Map<String, int>> summary(String date) async {
//     final sales = await ReportService.byDate(date);
//     final expenses = await ExpenseService.byDate(date);

//     final income = ReportService.totalIncome(sales);
//     final expense = ExpenseService.total(expenses);

//     return {
//       'income': income,
//       'expense': expense,
//       'net': income - expense,
//     };
//   }
// }