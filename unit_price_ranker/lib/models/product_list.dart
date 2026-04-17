// Stored in App-State (provider)
// Manages storing, adding, removing, and updating of products in product list

import 'package:flutter/material.dart';
import 'package:unit_price_ranker/models/product.dart';

class ProductList extends ChangeNotifier {
  List<Product> _products = [];

  List<Product> get products => _products;
}
