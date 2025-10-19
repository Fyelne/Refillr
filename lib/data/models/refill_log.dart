import 'package:stall_inventory/data/models/model_base.dart';

class RefillLog extends ModelBase {
  final DateTime date;
  final int amount;
  final int? productId;

  RefillLog({
    required super.id,
    required this.date,
    required this.amount,
    required this.productId,
  });

  factory RefillLog.fromJson(Map<String, dynamic> json) {
    return RefillLog(
      id: json['id'],
      date: DateTime.parse(json['date']),
      amount: json['amount'],
      productId: json['productId'],
    );
  }

  @override
  Map<String, Object?> toMap() {
    return {
      'id': id <= 0 ? null : id,
      'date': date.toIso8601String(),
      'amount': amount,
      'productId': productId,
    };
  }

  @override
  String toString() {
    return 'RefillLog{id: $id, date: $date, amount: $amount, productId: $productId}';
  }
}
