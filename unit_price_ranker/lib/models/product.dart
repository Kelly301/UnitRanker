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
<<<<<<< HEAD

  double get unitPrice => price / unitValue;
=======
>>>>>>> 6ecc9470cf1a91a9e2bfab053acbbfd918a79e5e
}
