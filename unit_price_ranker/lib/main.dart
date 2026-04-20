import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unit_price_ranker/models/product_list.dart';
import 'package:unit_price_ranker/pages/home_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => ProductList(), child: MainApp()),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: HomePage())),
    );
  }
}
