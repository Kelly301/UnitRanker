import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unit_price_ranker/models/product_list.dart';

class RankPage extends StatefulWidget {
  const RankPage({super.key});

  @override
  State<RankPage> createState() => _RankPageState();
}

class _RankPageState extends State<RankPage> {
  @override
  Widget build(BuildContext context) {
    //final products = context.watch<ProductList>().products;
    final products = [];

    //final compareValue = context.watch<ProductList>().compareValue;

    return Scaffold(
      appBar: AppBar(title: const Text('Rank Products')),

      body: products.isEmpty
          ? Center(child: Text('Press the button below!'))
          : Center(),

      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,

      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            onPressed: () {
              // TODO: camera action
            },
            child: const Icon(Icons.camera_alt),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            onPressed: () {
              // TODO: navigate to add product page
            },
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
