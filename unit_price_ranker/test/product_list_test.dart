// Test framework
import 'package:flutter_test/flutter_test.dart';

// Code to test
import 'package:unit_price_ranker/models/product.dart';
import 'package:unit_price_ranker/models/product_list.dart';
import 'package:unit_price_ranker/models/unit.dart';

void main() {
  group('ProductList Model Tests', () {
    setUp(() {
      final product = Product(
        name: 'Chips',
        price: 2.50,
        unitValue: 66,
        unit: Unit.gram,
      );
    });

    test('ProductList should have the expected category after it is set', () {
      // Setup
      final expected = UnitCategory.weight;
      final productList = ProductList();

      // Act
      productList.setCategory(UnitCategory.weight);
      final actual = productList.category;

      // Assert
      expect(actual, expected);
    });

    test('ProductList should show an empty list if there are no products', () {
      // Setup
      final expected = [];
      final productList = ProductList();

      // Act
      final actual = productList.products;

      expect(actual, expected);
    });
  });
}
