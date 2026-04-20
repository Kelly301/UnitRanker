import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unit_price_ranker/models/product.dart';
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

  // Used AI to create submit method. Check validation on all forms connected to form key instance, if everything is valid then create a product and add product to product list. Finally, return to RankPage
  void submit() {
    final isValid = _formKey.currentState!.validate();

    if (!isValid) return;

    final product = Product(
      name: nameController.text.trim(),
      price: double.parse(priceController.text),
      unitValue: double.parse(unitValueController.text),
      unit: selectedUnit!,
    );

    context.read<ProductList>().addProduct(product);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final category = context.watch<ProductList>().category;
    final filteredUnits = Unit.values
        .where((unit) => unit.category == category)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Add Product'), centerTitle: true),

      // I used AI to help with creating a ui template based on my planning design. It also helped with validation logic.
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: priceController,
                decoration: const InputDecoration(
                  labelText: "Price*",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return "Required";
                  final number = double.tryParse(value);
                  if (number == null) return "Invalid number";
                  if (number <= 0) return "Must be > 0";
                  return null;
                },
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: unitValueController,
                decoration: InputDecoration(
                  labelText: "${category!.label}*",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return "Required";
                  final number = double.tryParse(value);
                  if (number == null) return "Invalid number";
                  if (number <= 0) return "Must be > 0";
                  return null;
                },
              ),

              const SizedBox(height: 12),

              DropdownMenuFormField<Unit>(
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
                onSelected: (unit) {
                  selectedUnit = unit;
                },
                validator: (value) {
                  if (value == null) return "Required";
                  return null;
                },
              ),

              // Adds space between forms and add button
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: submit,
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
