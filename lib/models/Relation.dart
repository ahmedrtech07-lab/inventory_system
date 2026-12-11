class RelationItem {
  final int? relationId;
  final int productId;
  final int invoiceId;
  final int quantity;
  final double unitPrice;

  const RelationItem({
    this.relationId,
    required this.productId,
    required this.invoiceId,
    this.quantity = 1,
    required this.unitPrice,
  });

  double get totalPrice => quantity * unitPrice;

  factory RelationItem.fromMap(Map<String, dynamic> map) {
    return RelationItem(
      relationId: map['relation_id'] as int?,
      productId: map['product_id'] as int,
      invoiceId: map['invoice_id'] as int,
      quantity: (map['quantity'] as int?) ?? 1,
      unitPrice: (map['unit_price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'product_id': productId,
      'invoice_id': invoiceId,
      'quantity': quantity,
      'unit_price': unitPrice,
    };
    if (relationId != null) {
      map['relation_id'] = relationId;
    }
    return map;
  }

  RelationItem copyWith({
    int? relationId,
    int? productId,
    int? invoiceId,
    int? quantity,
    double? unitPrice,
  }) {
    return RelationItem(
      relationId: relationId ?? this.relationId,
      productId: productId ?? this.productId,
      invoiceId: invoiceId ?? this.invoiceId,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }
}