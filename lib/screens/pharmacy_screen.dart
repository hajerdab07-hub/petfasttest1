import 'package:flutter/material.dart';
import '../services/store_controller.dart';
import 'category_products_screen.dart';

const Color _pharmacyPink = Color(0xFFF4A7D3);

class PharmacyScreen extends StatelessWidget {
  final StoreController store;

  const PharmacyScreen({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return CategoryProductsScreen(
      store: store,
      category: 'Pharmacy',
      themeColor: _pharmacyPink,
    );
  }
}

// تستعملها home_screen، وتفتح نفس صفحة المنتجات
class PharmacyProductsScreen extends StatelessWidget {
  final StoreController store;
  final String mode;
  final String pageTitle;

  const PharmacyProductsScreen({
    super.key,
    required this.store,
    required this.mode,
    required this.pageTitle,
  });

  @override
  Widget build(BuildContext context) {
    return PharmacyScreen(store: store);
  }
}