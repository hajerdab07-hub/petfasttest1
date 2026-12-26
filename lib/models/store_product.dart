class StoreProduct {
  final String id;
  String name;
  double price;
  String category;
  String imagePath;
  double discountPercent;

  StoreProduct({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.imagePath,
    this.discountPercent = 0.0,
  });

  bool get hasDiscount => discountPercent > 0.0;

  double get effectivePrice {
    if (!hasDiscount) return price;
    final clamped = discountPercent.clamp(0.0, 90.0);
    return price * (1.0 - (clamped / 100.0));
  }

  String get formattedEffectivePrice =>
      '${effectivePrice.toStringAsFixed(0)} LYD';

  String get formattedOriginalPrice => '${price.toStringAsFixed(0)} LYD';

  String get discountBadgeText => '-${discountPercent.toStringAsFixed(0)}%';

  StoreProduct copyWith({
    String? id,
    String? name,
    double? price,
    String? category,
    String? imagePath,
    double? discountPercent,
  }) {
    return StoreProduct(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      category: category ?? this.category,
      imagePath: imagePath ?? this.imagePath,
      discountPercent: discountPercent ?? this.discountPercent,
    );
  }
}