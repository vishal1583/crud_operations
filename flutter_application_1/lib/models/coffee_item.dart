class CoffeeItem {
  final int? id;
  final String name;
  final String? description;
  final double price;
  final bool available;

  CoffeeItem({
    this.id,
    required this.name,
    this.description,
    required this.price,
    this.available = true,
  });

  /// Factory to create a CoffeeItem from JSON (from FastAPI)
  factory CoffeeItem.fromJson(Map<String, dynamic> json) {
    return CoffeeItem(
      id: json['id'],
      name: json['name'] ?? '',
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      available: json['available'] ?? true,
    );
  }

  /// Convert a CoffeeItem into JSON (for sending to FastAPI)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'available': available,
    };
  }
}
