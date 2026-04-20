import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unit_price_ranker/models/product_list.dart';
import 'package:unit_price_ranker/pages/add_page.dart';
import 'package:unit_price_ranker/pages/ocr_page.dart';
import 'package:unit_price_ranker/models/unit.dart';

class RankPage extends StatefulWidget {
  const RankPage({super.key});

  @override
  State<RankPage> createState() => _RankPageState();
}

class _RankPageState extends State<RankPage> {
  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductList>().products;
    final category = context.watch<ProductList>().category;

    // String compareValue;

    return Scaffold(
      appBar: AppBar(title: const Text('Rank Products')),

      // Used AI for ui template and logic to display either message or products
      body: products.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('No products to compare!'),
                  Text('Add Products to see ranking.'),
                ],
              ),
            )
          : ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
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
              },
            ),

      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,

      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'camera',
            onPressed: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => const OCRPage())),
            child: const Icon(Icons.camera_alt),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: 'add',
            onPressed: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => const AddPage())),
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
