import 'package:equatable/equatable.dart';

class OrderModel extends Equatable {
  final String id;
  final String incrementId;
  final String status;
  final String customerEmail;
  final double grandTotal;
  final String currencyCode;
  final DateTime? createdAt;
  final int itemCount;

  const OrderModel({
    required this.id,
    required this.incrementId,
    required this.status,
    required this.customerEmail,
    required this.grandTotal,
    required this.currencyCode,
    required this.createdAt,
    required this.itemCount,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    final items = (json['items'] as List?) ?? const [];

    return OrderModel(
      id: (json['entity_id'] ?? json['id'] ?? '').toString(),
      incrementId: (json['increment_id'] ?? '').toString(),
      status: (json['status'] ?? '').toString(),
      customerEmail: (json['customer_email'] ?? '').toString(),
      grandTotal: double.tryParse('${json['grand_total'] ?? 0}') ?? 0,
      currencyCode: (json['order_currency_code'] ?? 'INR').toString(),
      createdAt:
          json['created_at'] != null
              ? DateTime.tryParse(json['created_at'].toString())
              : null,
      itemCount: items.length,
    );
  }

  @override
  List<Object?> get props => [
    id,
    incrementId,
    status,
    customerEmail,
    grandTotal,
    currencyCode,
    createdAt,
    itemCount,
  ];
}
