import 'package:inventory_system/models/Categories/Products.dart';

class Invoice {
  final int? invoiceId;
  final String invoiceName;
  final double totalPrice;
  final DateTime createdAt;
   List<Products> totalProduct;

   Invoice({
    this.invoiceId,
    this.invoiceName = 'Invoice',
    required this.totalPrice,
    required this.createdAt,
    this.totalProduct = const [],
  });

  factory Invoice.fromMap(Map<String, Object?> map) {
    final rawDate = map['created_at'];
    DateTime parsedDate = DateTime.now();

    if (rawDate is DateTime) {
      parsedDate = rawDate;
    } else if (rawDate is String && rawDate.trim().isNotEmpty) {
      parsedDate = DateTime.tryParse(rawDate.trim()) ?? DateTime.now();
    }

    return Invoice(
      invoiceId: (map['invoice_id'] as num?)?.toInt(),
      invoiceName: (map['invoice_name'] as String?)?.trim().isNotEmpty == true
          ? (map['invoice_name'] as String).trim()
          : 'Invoice',
      totalPrice: (map['total_price'] as num?)?.toDouble() ?? 0.0,
      createdAt: parsedDate,
      totalProduct: const [],
    );
  }

  Map<String, Object?> toMap() {
    return {
      if (invoiceId != null) 'invoice_id': invoiceId,
      'invoice_name': invoiceName,
      'total_price': totalPrice,
      'created_at': createdAt.toIso8601String(),
    };
  }

  Invoice copyWith({
    int? invoiceId,
    String? invoiceName,
    double? totalPrice,
    DateTime? createdAt,
    List<Products>? totalProduct,
  }) {
    return Invoice(
      invoiceId: invoiceId ?? this.invoiceId,
      invoiceName: invoiceName ?? this.invoiceName,
      totalPrice: totalPrice ?? this.totalPrice,
      createdAt: createdAt ?? this.createdAt,
      totalProduct: totalProduct ?? this.totalProduct,
    );
  }
}