// Stored in App-State (provider)
// Manages storing, adding, removing, and updating of products in product list

import 'package:flutter/material.dart';

class ProductList extends ChangeNotifier {
  List<Product> _products = [];
  
  List<Product> get products => _products;
}
