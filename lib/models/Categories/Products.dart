
import 'package:flutter/widgets.dart';

class Products{
  int product_id;
  String product_name;
  String qr;
  int stock;
  double price;
  int categories_id;
  int quantity;


  Products({
    this.product_id=0,
    required this.price,
    required this.categories_id,
    required this.product_name,
    required this.qr,
    required this.stock,
    this.quantity=0

  });

  factory Products.fromMap(Map<String, Object?> map) {
    return Products(
      product_id: (map['product_id'] as num?)?.toInt() ?? 0,
      product_name: (map['product_name'] as String?) ?? '',
      qr: (map['brand'] as String?) ??'',
      stock: (map['stock'] as num?)?.toInt() ?? 0,
      price: (map['price'] as num?)?.toDouble() ?? 0,
      categories_id: (map['categories_id'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, Object?> toMap() {
    return {
      if (product_id != 0) 'product_id': product_id,
      'product_name': product_name,
      'brand':qr,
      'stock':stock,
      'price':price,
      'categories_id':categories_id
    };
  }
}