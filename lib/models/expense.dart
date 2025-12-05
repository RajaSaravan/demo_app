class Expense {
  final String id;
  final String title;
  final double amount;
  final String category;
  final DateTime date;
  final double? latitude;
  final double? longitude;
  final String? address;
  final String? notes;
  final bool isAutoCategorized;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.latitude,
    this.longitude,
    this.address,
    this.notes,
    this.isAutoCategorized = false,
  });

  Expense copyWith({
    String? id,
    String? title,
    double? amount,
    String? category,
    DateTime? date,
    double? latitude,
    double? longitude,
    String? address,
    String? notes,
    bool? isAutoCategorized,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      isAutoCategorized: isAutoCategorized ?? this.isAutoCategorized,
    );
  }
}

