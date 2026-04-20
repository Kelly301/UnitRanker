import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unit_price_ranker/models/product_list.dart';
import 'package:unit_price_ranker/models/unit.dart';
import 'package:unit_price_ranker/pages/rank_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  UnitCategory? category;

  // Reference(AI and https://api.flutter.dev/flutter/material/AlertDialog-class.html): AI provided base code, then I checked documentation on the flutter website for understanding. Pop up alert where user may "cancel" to close the alert with no changes or "confirm" to setCategory, thus clearing product list and navigating to empty rankpage
  Future<bool> confirmCategoryChange(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Change unit category?"),
        content: const Text(
          "This will clear all current products from your list.",
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Continue"),
          ),
        ],
      ),
    );

    return result == true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Select a unit category:',
              style: TextStyle(fontSize: 18),
            ),
            // Reference (https://api.flutter.dev/flutter/material/DropdownMenu-class.html): Creating a drop-down menu with entries for each unit category
            DropdownMenu(
              enableFilter: false,
              enableSearch: false,
              initialSelection: UnitCategory.weight,
              onSelected: (value) {
                setState(() {
                  category = value;
                });
              },
              dropdownMenuEntries: <DropdownMenuEntry<UnitCategory>>[
                DropdownMenuEntry(value: UnitCategory.weight, label: "Weight"),
                DropdownMenuEntry(value: UnitCategory.volume, label: "Volume"),
                DropdownMenuEntry(value: UnitCategory.length, label: "Length"),
                DropdownMenuEntry(value: UnitCategory.area, label: "Area"),
                DropdownMenuEntry(value: UnitCategory.count, label: "Count"),
              ],
            ),
            ElevatedButton(
              onPressed: category == null
                  ? null
                  : () {
                      // Accesses the provider instance once in order to update/set the category
                      final products = context.read<ProductList>().products;
                      // Setting category will clear product list, only do so after checks
                      if (products.isEmpty ||
                          products[0].unit.category != category) {
                        // Warns user that changing a previously selected category (will clear products in the list)
                        if (products[0].unit.category != category) {}

                        context.read<ProductList>().setCategory(category!);
                      }

                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const RankPage(),
                        ),
                      );
                    },

              child: const Text('Start Comparing'),
            ),
          ],
        ),
      ),
    );
  }
}
