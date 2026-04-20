import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unit_price_ranker/models/product.dart';
import 'package:unit_price_ranker/models/product_list.dart';
import 'package:unit_price_ranker/pages/add_page.dart';
import 'package:unit_price_ranker/pages/ocr_page.dart';
import 'package:unit_price_ranker/models/unit.dart';
import 'package:unit_price_ranker/widgets/product_card.dart';

class RankPage extends StatefulWidget {
  const RankPage({
    required this.darkMode,
    required this.onThemeChanged,
    super.key,
  });

  final bool darkMode;
  final Function(bool) onThemeChanged;

  @override
  State<RankPage> createState() => _RankPageState();
}

class _RankPageState extends State<RankPage> {
  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductList>().products;
    final rankedProducts = context.watch<ProductList>().rankedProducts;
    final category = context.watch<ProductList>().category;

    // String compareValue;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rank Products'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(widget.darkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              widget.onThemeChanged(!widget.darkMode);
            },
            tooltip: widget.darkMode
                ? 'Switch to Light Mode'
                : 'Switch to Dark Mode',
          ),
        ],
      ),

      // Used AI for ui template and logic to display either message or products
      body: products.isEmpty
          ? Center(
              child: Column(
                children: [
                  SizedBox(height: 350),
                  Text('No products to compare!'),
                  Text('Add Products to see ranking.'),
                ],
              ),
            )
          : ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = rankedProducts[index];
                return ProductCard(product: product, category: category);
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
