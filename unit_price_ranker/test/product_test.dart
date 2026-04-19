// Test framework
import 'package:flutter_test/flutter_test.dart';

// Code to test
import 'package:unit_price_ranker/models/product.dart';
import 'package:unit_price_ranker/models/unit.dart';

void main() {
  // A reference to the product list model
  late Product product;

  group('Product Model Tests', () {
    setUp(() {
      product = Product(
        name: 'Chips',
        price: 2.50,
        unitValue: 66,
        unit: Unit.gram,
      );
    });

    test(
      'Product should have a readable name, price, unitValue, and unit property',
      () {
        // expect() <- asserts that arg 1 == arg 2
        expect(product.name, 'Chips');
        expect(product.price, 2.50);
        expect(product.unitValue, 66);
        expect(product.unit, Unit.gram);
      },
    );

    test(
      'Product with no name should have a readable price, unitValue, and unit property',
      () {
        product = Product(price: 2.50, unitValue: 66, unit: Unit.gram);
        // expect() <- asserts that arg 1 == arg 2
        expect(product.name, null);
        expect(product.price, 2.50);
        expect(product.unitValue, 66);
        expect(product.unit, Unit.gram);
      },
    );
  });
}
