// Data model used to create temp products in stateful pages (Add Page)

import 'package:unit_price_ranker/models/unit.dart';

class Product {
  final String? name;
  final double price;
  final double unitValue;
  final Unit unit;

  Product({
    this.name,
    required this.price,
    required this.unitValue,
    required this.unit,
  });

  double get unitPrice => price / unitValue;
}
