// Stored in App-State (provider)
// Manages storing, adding, removing, and updating of products in product list
<<<<<<< HEAD
// Unit category is part of product list for easier saving/history option in the future

import 'package:flutter/material.dart';
import 'package:unit_price_ranker/models/product.dart';
import 'package:unit_price_ranker/models/unit.dart';

class ProductList extends ChangeNotifier {
  final List<Product> _products = [];
  UnitCategory? _category;

  List<Product> get products => _products;
  UnitCategory? get category => _category;

  void setCategory(UnitCategory category) {
    _category = category;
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
=======

import 'package:flutter/material.dart';
import 'package:unit_price_ranker/models/product.dart';

class ProductList extends ChangeNotifier {
  List<Product> _products = [];

  List<Product> get products => _products;
>>>>>>> 6ecc9470cf1a91a9e2bfab053acbbfd918a79e5e
}
