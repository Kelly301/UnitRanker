// Stored in App-State (provider)
// Manages storing, adding, removing, and updating of products in product list
// Unit category is part of product list for easier saving/history option in the future

import 'package:flutter/material.dart';
import 'package:unit_price_ranker/models/product.dart';
import 'package:unit_price_ranker/models/unit.dart';

class ProductList extends ChangeNotifier {
  final List<Product> _products = [];
  UnitCategory? _category;

  List<Product> get products => _products;
  UnitCategory? get category => _category;

  // Unsed AI to create sorting logic that cal be called in the rank page without mutating original products list
  List<Product> get rankedProducts {
    final ranked = [...products];

    ranked.sort((a, b) => a.unitPrice.compareTo(b.unitPrice));

    return ranked;
  }

  void setCategory(UnitCategory category) {
    _category = category;
    products.clear;
    notifyListeners();
  }

  void addProduct(Product product) {
    _products.add(product);
    notifyListeners();
  }

  void removeProduct(Product product) {
    _products.remove(product);
    notifyListeners();
  }

  void updateProduct(Product product, Product newProduct) {
    int index = _products.indexOf(product);
    _products[index] = newProduct;
    notifyListeners();
  }
}
