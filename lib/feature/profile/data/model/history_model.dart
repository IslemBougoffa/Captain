class HistoryModel {
  final String title;
  final String dateTime;
  final String amount;
  final String status;

  HistoryModel({required this.title, required this.dateTime, required this.amount, required this.status});

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(title: json['title'] ?? '', dateTime: json['dateTime'] ?? '', amount: json['amount'] ?? '', status: json['status'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'title': title, 'dateTime': dateTime, 'amount': amount, 'status': status};
  }
}
