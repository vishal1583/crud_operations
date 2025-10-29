import 'package:flutter_application_1/services/api_service.dart';
import '../models/coffee_item.dart';

class CoffeeItemService {

  CoffeeItemService({required this.apiService});
  
  final ApiService apiService;

  Future<List<CoffeeItem>> fetchCoffeeItems() async {
    final data = await apiService.get('/coffee-items/');
    return (data as List).map((json) => CoffeeItem.fromJson(json)).toList();
  }

  Future<CoffeeItem> fetchCoffeeItemDetails(int id) async {
    final data = await apiService.get('/coffee-items/$id/');
    return CoffeeItem.fromJson(data);
  }

  Future<CoffeeItem> createCoffeeItem(CoffeeItem item) async {
    final data = await apiService.post('/coffee-items/', item.toJson());
    return CoffeeItem.fromJson(data);
  }

  Future<CoffeeItem> updateCoffeeItem(int id, CoffeeItem item) async {
    final data = await apiService.put('/coffee-items/$id/', item.toJson());
    return CoffeeItem.fromJson(data);
  }

  Future<void> deleteCoffeeItem(int id) async {
    await apiService.delete('/coffee-items/$id/');
  }
}
