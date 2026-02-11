class TransactionModel {
  final int? id;
  final String date;
  final int total;
  final int pay;
  final int change;

  TransactionModel({
    this.id,
    required this.date,
    required this.total,
    required this.pay,
    required this.change,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'total': total,
      'pay': pay,
      'change': change,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'],
      date: map['date'],
      total: map['total'],
      pay: map['pay'],
      change: map['change'],
    );
  }
}