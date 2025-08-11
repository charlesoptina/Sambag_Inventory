class TabItem {
  final int? id;
  final int tabId;
  final String productName;
  final double price;
  final int quantity;
  final double totalPrice;
  final DateTime addedDate;

  TabItem({
    this.id,
    required this.tabId,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.totalPrice,
    required this.addedDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'tab_id': tabId,
      'product_name': productName,
      'price': price,
      'quantity': quantity,
      'total_price': totalPrice,
      'added_date': addedDate.millisecondsSinceEpoch,
    };
  }

  factory TabItem.fromMap(Map<String, dynamic> map) {
    return TabItem(
      id: map['id'],
      tabId: map['tab_id'],
      productName: map['product_name'],
      price: map['price']?.toDouble() ?? 0.0,
      quantity: map['quantity'],
      totalPrice: map['total_price']?.toDouble() ?? 0.0,
      addedDate: DateTime.fromMillisecondsSinceEpoch(map['added_date']),
    );
  }

  TabItem copyWith({
    int? id,
    int? tabId,
    String? productName,
    double? price,
    int? quantity,
    double? totalPrice,
    DateTime? addedDate,
  }) {
    return TabItem(
      id: id ?? this.id,
      tabId: tabId ?? this.tabId,
      productName: productName ?? this.productName,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      totalPrice: totalPrice ?? this.totalPrice,
      addedDate: addedDate ?? this.addedDate,
    );
  }
}
