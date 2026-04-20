import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unit_price_ranker/managers/preferences_manager.dart';
import 'package:unit_price_ranker/models/product_list.dart';
import 'package:unit_price_ranker/models/unit.dart';
import 'package:unit_price_ranker/pages/rank_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    required this.darkMode,
    required this.onThemeChanged,
    super.key,
  });

  final bool darkMode;
  final Function(bool) onThemeChanged;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _prefsManager = PreferencesManager.instance;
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
      appBar: AppBar(
        title: const Text('Home'),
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
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 200),
              const Text(
                'Select a unit category:',
                style: TextStyle(fontSize: 18),
              ),
              // Reference (https://api.flutter.dev/flutter/material/DropdownMenu-class.html): Creating a drop-down menu with entries for each unit category
              DropdownMenu(
                enableFilter: false,
                enableSearch: false,
                initialSelection: category,
                onSelected: (value) {
                  setState(() {
                    category = value;
                  });
                },
                dropdownMenuEntries: <DropdownMenuEntry<UnitCategory>>[
                  DropdownMenuEntry(
                    value: UnitCategory.weight,
                    label: "Weight",
                  ),
                  DropdownMenuEntry(
                    value: UnitCategory.volume,
                    label: "Volume",
                  ),
                  DropdownMenuEntry(
                    value: UnitCategory.length,
                    label: "Length",
                  ),
                  DropdownMenuEntry(value: UnitCategory.area, label: "Area"),
                  DropdownMenuEntry(value: UnitCategory.count, label: "Count"),
                ],
              ),
              SizedBox(height: 15),
              ElevatedButton(
                onPressed: category == null
                    ? null
                    : () async {
                        // context.read accesses the provider instance once in order to update/set the category
                        final productList = context.read<ProductList>();
                        final products = productList.products;

                        final hasProducts = products.isNotEmpty;
                        final currentCategory = hasProducts
                            ? products.first.unit.category
                            : null;

                        final isSameCategory =
                            hasProducts && currentCategory == category;
                        final isDifferentCategory =
                            hasProducts && currentCategory != category;

                        // Case 1: same category → just navigate
                        if (isSameCategory) {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => RankPage(
                                darkMode: widget.darkMode,
                                onThemeChanged: widget.onThemeChanged,
                              ),
                            ),
                          );
                          return;
                        }

                        // Case 2: different category → confirm first
                        if (isDifferentCategory) {
                          final confirmed = await confirmCategoryChange(
                            context,
                          );
                          if (!context.mounted || confirmed != true) return;
                        }

                        // Case 3: no products OR confirmed change → set category
                        productList.setCategory(category!);

                        // Navigate
                        if (!context.mounted) return;

                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => RankPage(
                              darkMode: widget.darkMode,
                              onThemeChanged: widget.onThemeChanged,
                            ),
                          ),
                        );
                      },
                child: const Text('Start Comparing'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
