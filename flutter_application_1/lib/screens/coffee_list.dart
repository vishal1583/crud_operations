import 'package:flutter/material.dart';
import '../services/coffee_item_service.dart';
import '../services/api_service.dart';
import '../models/coffee_item.dart';
import 'add_coffee.dart'; 
import 'package:intl/intl.dart';


class CoffeeListScreen extends StatefulWidget {
  const CoffeeListScreen({super.key});

  @override
  State<CoffeeListScreen> createState() => _CoffeeListScreenState();
}

class _CoffeeListScreenState extends State<CoffeeListScreen> {
  late final CoffeeItemService coffeeItemService;
  List<CoffeeItem> coffeeItems = [];
  bool isLoading = true;
  String? errorMessage;

  final NumberFormat currencyFormat = NumberFormat.currency(
    locale: 'en_IN', // Indian locale
    symbol: '₹',
  );

  @override
  void initState() {
    super.initState();
    coffeeItemService = CoffeeItemService(apiService: ApiService());
    fetchCoffeeItems();
  }

  Future<void> fetchCoffeeItems() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final items = await coffeeItemService.fetchCoffeeItems();
      setState(() {
        coffeeItems = items;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load coffee items: $e';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> deleteCoffeeItem(int id) async {
    try {
      await coffeeItemService.deleteCoffeeItem(id);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('☕ Coffee deleted successfully')),
      );
      fetchCoffeeItems();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('❌ Failed to delete: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coffee Menu'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: fetchCoffeeItems,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: fetchCoffeeItems,
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : errorMessage != null
                ? Center(child: Text(errorMessage!))
                : coffeeItems.isEmpty
                    ? const Center(child: Text('No coffee items found.'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(8),
                        itemCount: coffeeItems.length,
                        itemBuilder: (context, index) {
                          final item = coffeeItems[index];
                          final formattedPrice =
                              currencyFormat.format(item.price);

                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            elevation: 2,
                            child: ListTile(
                              title: Text(
                                item.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                '${item.description ?? ''}\n$formattedPrice',
                              ),
                              isThreeLine: true,
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    item.available
                                        ? Icons.coffee
                                        : Icons.coffee_outlined,
                                    color: item.available
                                        ? Colors.brown
                                        : Colors.grey,
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete),
                                    color: Colors.red,
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (_) => AlertDialog(
                                          title: const Text('Delete Coffee'),
                                          content: const Text(
                                              'Are you sure you want to delete this item?'),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context),
                                              child: const Text('Cancel'),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                                deleteCoffeeItem(item.id!);
                                              },
                                              child: const Text('Delete'),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddCoffeeScreen(),
            ),
          );
          fetchCoffeeItems();
        },
        label: const Text('Add Coffee'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
