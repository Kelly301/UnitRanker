import 'package:flutter/material.dart';
import 'package:unit_price_ranker/models/product.dart';
import 'package:unit_price_ranker/models/unit.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.category});

  final Product product;
  final UnitCategory? category;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(product.name == null ? "" : product.name!),
        subtitle: Text(
          'Price: ${product.price} | '
          '${category!.label}: ${product.unitValue}${product.unit.symbol}',
        ),
        trailing: Text(
          '\$${product.unitPrice.toStringAsFixed(2)} / ${product.unit.symbol}',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
