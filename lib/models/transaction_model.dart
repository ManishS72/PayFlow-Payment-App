class TransactionModel {
  final String id;
  final String title;
  final double amount;
  final String type;
  final String status;
  final String date;
  

  const TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.status,
    required this.date,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      title: json['title'],
      amount: (json['amount'] as num).toDouble(),
      type: json['type'],
      status: json['status'],
      date: json['date'],
    );
  }
}
