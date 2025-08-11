class CustomerTab {
  final int? id;
  final String customerName;
  final DateTime createdDate;
  final DateTime? settledDate;
  final bool isSettled;
  final double totalAmount;

  CustomerTab({
    this.id,
    required this.customerName,
    required this.createdDate,
    this.settledDate,
    this.isSettled = false,
    required this.totalAmount,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customer_name': customerName,
      'created_date': createdDate.millisecondsSinceEpoch,
      'settled_date': settledDate?.millisecondsSinceEpoch,
      'is_settled': isSettled ? 1 : 0,
      'total_amount': totalAmount,
    };
  }

  factory CustomerTab.fromMap(Map<String, dynamic> map) {
    return CustomerTab(
      id: map['id'],
      customerName: map['customer_name'],
      createdDate: DateTime.fromMillisecondsSinceEpoch(map['created_date']),
      settledDate: map['settled_date'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['settled_date'])
          : null,
      isSettled: map['is_settled'] == 1,
      totalAmount: map['total_amount']?.toDouble() ?? 0.0,
    );
  }

  CustomerTab copyWith({
    int? id,
    String? customerName,
    DateTime? createdDate,
    DateTime? settledDate,
    bool? isSettled,
    double? totalAmount,
  }) {
    return CustomerTab(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      createdDate: createdDate ?? this.createdDate,
      settledDate: settledDate ?? this.settledDate,
      isSettled: isSettled ?? this.isSettled,
      totalAmount: totalAmount ?? this.totalAmount,
    );
  }
}
