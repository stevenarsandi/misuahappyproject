class ExpenseModel {
  final int id;
  final String date;
  final String title;
  final int amount;
  final String note;

  ExpenseModel({
    required this.id,
    required this.date,
    required this.title,
    required this.amount,
    required this.note,
  });

  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      id: map['id'],
      date: map['date'],
      title: map['title'],
      amount: map['amount'],
      note: map['note'] ?? '',
    );
  }
}