class FoodItem {
  final int? id;
  final String name;
  final String quantity;
  final String category;
  final DateTime? datePurchased;
  final DateTime? expirationDate;
  final String? notes;
  final String? imagePath;
  final double? price;
  final int stock;

  FoodItem({
    this.id,
    required this.name,
    required this.quantity,
    required this.category,
    this.datePurchased,
    this.expirationDate,
    this.notes,
    this.imagePath,
    this.price,
    required this.stock,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'category': category,
      'date_purchased': datePurchased?.millisecondsSinceEpoch,
      'expiration_date': expirationDate?.millisecondsSinceEpoch,
      'notes': notes,
      'image_path': imagePath,
      'price': price,
      'stock': stock,
    };
  }

  factory FoodItem.fromMap(Map<String, dynamic> map) {
    return FoodItem(
      id: map['id'],
      name: map['name'],
      quantity: map['quantity'],
      category: map['category'],
      datePurchased: map['date_purchased'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['date_purchased'])
          : null,
      expirationDate: map['expiration_date'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['expiration_date'])
          : null,
      notes: map['notes'],
      imagePath: map['image_path'],
      price: map['price']?.toDouble(),
      stock: map['stock'],
    );
  }

  FoodItem copyWith({
    int? id,
    String? name,
    String? quantity,
    String? category,
    DateTime? datePurchased,
    DateTime? expirationDate,
    String? notes,
    String? imagePath,
    double? price,
    int? stock,
  }) {
    return FoodItem(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      category: category ?? this.category,
      datePurchased: datePurchased ?? this.datePurchased,
      expirationDate: expirationDate ?? this.expirationDate,
      notes: notes ?? this.notes,
      imagePath: imagePath ?? this.imagePath,
      price: price ?? this.price,
      stock: stock ?? this.stock,
    );
  }
}
