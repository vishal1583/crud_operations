import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../services/coffee_item_service.dart';
import '../models/coffee_item.dart';

class AddCoffeeScreen extends StatefulWidget {
  const AddCoffeeScreen({super.key});

  @override
  State<AddCoffeeScreen> createState() => _AddCoffeeScreenState();
}

class _AddCoffeeScreenState extends State<AddCoffeeScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  bool isAvailable = true;
  bool isLoading = false;

  late final CoffeeItemService coffeeItemService;

  @override
  void initState() {
    super.initState();
    coffeeItemService = CoffeeItemService(apiService: ApiService());
  }

  Future<void> sendCoffeeData() async {
    if (!_formKey.currentState!.validate()) return;
    // '!' in the beginning is a NOT operator

    setState(() => isLoading = true);

    final coffeeData = CoffeeItem(
      name: nameController.text.trim(),
      description: descriptionController.text.trim(),
      price: double.tryParse(priceController.text) ?? 0.0,
      available: isAvailable,
    );

    try {
      await coffeeItemService.createCoffeeItem(coffeeData);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('☕ Coffee added successfully!')),
      );

      // Clear form fields
      nameController.clear();
      descriptionController.clear();
      priceController.clear();
      setState(() => isAvailable = true);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('❌ Failed to add coffee: $e')));
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Coffee')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: <Widget>[
            TextFormField(
              controller: nameController,
              validator: (value) =>
                  (value == null || value.isEmpty) ? 'Enter coffee name' : null,
              decoration: const InputDecoration(
                labelText: 'Coffee Name',
                helperText: '',
              ),
            ),
            const SizedBox(height: 4),
            TextFormField(
              controller: descriptionController,
              validator: (value) =>
                  (value == null || value.isEmpty) ? 'Enter description' : null,
              decoration: const InputDecoration(
                labelText: 'Description',
                helperText: '',
              ),
            ),
            const SizedBox(height: 4),
            TextFormField(
              controller: priceController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Enter coffee price';
                }
                final parsed = double.tryParse(value);
                if (parsed == null || parsed <= 0) {
                  return 'Enter a valid price';
                }
                return null;
              },
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Price (₹)',
                helperText: '',
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'Availability',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            RadioListTile<bool>(
              tileColor: Colors.white,
              selectedTileColor: Colors.white,
              value: true,
              groupValue: isAvailable,
              onChanged: (value) => setState(() => isAvailable = value!),
              title: const Text('Available'),
            ),
            const SizedBox(height: 5),
            RadioListTile<bool>(
              value: false,
              tileColor: Colors.white,
              selectedTileColor: Colors.white,
              groupValue: isAvailable,
              onChanged: (value) => setState(() => isAvailable = value!),
              title: const Text('Not Available'),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: isLoading ? null : sendCoffeeData,
              icon: isLoading
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.add),
              label: Text(isLoading ? 'Adding...' : 'Add Coffee'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 24,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
