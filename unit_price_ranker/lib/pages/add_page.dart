import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unit_price_ranker/models/product_list.dart';
import 'package:unit_price_ranker/models/unit.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final unitValueController = TextEditingController();
  final unitController = TextEditingController();

  Unit? selectedUnit;

  @override
  void dispose() {
    // Always dispose controllers
    nameController.dispose();
    priceController.dispose();
    unitValueController.dispose();
    unitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final category = context.watch<ProductList>().category;
    final filteredUnits = Unit.values
        .where((unit) => unit.category == category)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Add Product')),

      // I used AI to help with creating a ui template based on my planning design
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: priceController,
                decoration: const InputDecoration(
                  labelText: "Price*",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),

              TextField(
                controller: unitValueController,
                decoration: const InputDecoration(
                  labelText: "${toString(category!)}*",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),

              DropdownMenu<Unit>(
                controller: unitController,
                label: const Text("Unit*"),
                inputDecorationTheme: const InputDecorationTheme(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 16,
                  ),
                ),
                dropdownMenuEntries: filteredUnits.map((unit) {
                  return DropdownMenuEntry<Unit>(
                    value: unit,
                    label: unit.symbol,
                  );
                }).toList(),
                onSelected: (unit) {},
              ),

              // Adds space between forms and add button
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text("Add Product"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
