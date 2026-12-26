import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/store_product.dart';
import 'orders_database.dart';

class StoreController extends ChangeNotifier {
  StoreController._();
  static final StoreController instance = StoreController._();

  static const String adminUsername = 'admin';
  static const String adminPassword = '123456';
  static const double monthlySalesTarget = 10000.0;

  String role = 'customer';
  bool isLoggedIn = false;
  String currentUserName = '';
  int visitorsCount = 0;
  int savedOrdersCount = 0;
  double totalSalesAmount = 0.0;

  final List<CartItem> cart = [];

  static final List<StoreProduct> _defaultProducts = [
    StoreProduct(
      id: 'p1',
      name: 'VegeBones Soft Bone Dog Treat',
      price: 230,
      category: 'Dog',
      imagePath: 'images/prod_dog_treat.png',
    ),
    StoreProduct(
      id: 'p2',
      name: 'Royal Dry Dog Food 3kg',
      price: 185,
      category: 'Dog',
      imagePath: 'images/prod_dog_food.png',
    ),
    StoreProduct(
      id: 'p3',
      name: 'Felix Chicken Wet Cat Pouch 85g',
      price: 55,
      category: 'Cat',
      imagePath: 'images/prod_cat_food.png',
    ),
    StoreProduct(
      id: 'p4',
      name: 'Ramlah Premium Cat Litter',
      price: 199,
      category: 'Cat',
      imagePath: 'images/prod_cat_litter.jpg',
    ),
    StoreProduct(
      id: 'p5',
      name: 'Mixed Seeds Bird Food 1kg',
      price: 35,
      category: 'Bird',
      imagePath: 'images/prod_bird_food.png',
    ),
    StoreProduct(
      id: 'p6',
      name: 'Goldfish Flakes Food 250g',
      price: 30,
      category: 'Fish',
      imagePath: 'images/prod_fish_food.png',
    ),
    StoreProduct(
      id: 'p7',
      name: 'Hamster & Rabbit Crunchy Mix',
      price: 40,
      category: 'Small Pets',
      imagePath: 'images/prod_small_pet_food.png',
    ),
    StoreProduct(
      id: 'p8',
      name: 'Fleas & Ticks Care Spray',
      price: 95,
      category: 'Pharmacy',
      imagePath: 'images/prod_pharm_flea_tick.png',
    ),
  ];

  final List<StoreProduct> products = List<StoreProduct>.from(_defaultProducts);

  bool get isAdmin => role == 'admin' && isLoggedIn;

  int get cartCount =>
      cart.fold<int>(0, (sum, item) => sum + item.quantity);

  double get cartSubtotal =>
      cart.fold<double>(0.0, (sum, item) => sum + item.lineTotal);

  double get salesPercentage =>
      ((totalSalesAmount / monthlySalesTarget) * 100.0).clamp(0.0, 100.0);

  static double parsePrice(String priceText) {
    final cleaned = priceText.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0.0;
  }

  Future<void> recordVisitor() async {
    visitorsCount++;
    notifyListeners();
  }

  Future<void> loadProducts() async {
    final rows = await OrdersDatabase.instance.fetchProducts();
    if (rows.isEmpty) {
      for (final p in _defaultProducts) {
        await OrdersDatabase.instance.upsertProduct(
          id: p.id,
          name: p.name,
          price: p.price,
          category: p.category,
          imagePath: p.imagePath,
          discountPercent: p.discountPercent,
        );
      }
      products
        ..clear()
        ..addAll(_defaultProducts);
      notifyListeners();
      return;
    }

    final loaded = rows.map((row) {
      final product = StoreProduct(
        id: row['id'].toString(),
        name: row['name'].toString(),
        price: (row['price'] as num?)?.toDouble() ?? 0.0,
        category: row['category'].toString(),
        imagePath: row['image_path'].toString(),
      );
      product.discountPercent =
          (row['discount_percent'] as num?)?.toDouble() ?? 0.0;
      return product;
    }).toList();

    products
      ..clear()
      ..addAll(loaded);
    notifyListeners();
  }

  Future<void> refreshOrdersCount() async {
    final rows = await OrdersDatabase.instance.fetchOrders();
    savedOrdersCount = rows.length;
    double sum = 0.0;
    for (final row in rows) {
      final rawVal = row['total_value'];
      if (rawVal is num) {
        sum += rawVal.toDouble();
      } else {
        sum += parsePrice((row['total'] ?? '0').toString());
      }
    }
    totalSalesAmount = sum;
    notifyListeners();
  }

  bool signIn({
    required String targetRole,
    required String username,
    required String password,
  }) {
    if (targetRole == 'admin') {
      final validAdmin =
          (username.trim() == adminUsername && password.trim() == adminPassword) ||
              (username.trim().isEmpty && password.trim().isEmpty);
      if (!validAdmin) return false;
    }
    role = targetRole;
    isLoggedIn = true;
    currentUserName = username.trim().isEmpty
        ? (targetRole == 'admin' ? 'Store Manager' : 'Customer')
        : username.trim();
    notifyListeners();
    return true;
  }

  void signOut() {
    role = 'customer';
    isLoggedIn = false;
    currentUserName = '';
    notifyListeners();
  }

  Future<void> addProduct(StoreProduct product) async {
    products.add(product);
    notifyListeners();
    await OrdersDatabase.instance.upsertProduct(
      id: product.id,
      name: product.name,
      price: product.price,
      category: product.category,
      imagePath: product.imagePath,
      discountPercent: product.discountPercent,
    );
  }

  Future<void> updateProduct(StoreProduct updated) async {
    final idx = products.indexWhere((p) => p.id == updated.id);
    if (idx >= 0) {
      products[idx] = updated;
      for (final item in cart) {
        if (item.product.id == updated.id) {
          item.product.name = updated.name;
          item.product.price = updated.price;
          item.product.category = updated.category;
          item.product.imagePath = updated.imagePath;
          item.product.discountPercent = updated.discountPercent;
        }
      }
      notifyListeners();
      await OrdersDatabase.instance.upsertProduct(
        id: updated.id,
        name: updated.name,
        price: updated.price,
        category: updated.category,
        imagePath: updated.imagePath,
        discountPercent: updated.discountPercent,
      );
    }
  }

  Future<void> deleteProduct(String id) async {
    products.removeWhere((p) => p.id == id);
    cart.removeWhere((c) => c.product.id == id);
    notifyListeners();
    await OrdersDatabase.instance.deleteProductRow(id);
  }

  Future<void> applyProductDiscount(String productId, double percent) async {
    final safe = percent.clamp(0.0, 90.0);
    for (final p in products) {
      if (p.id == productId) {
        p.discountPercent = safe;
        await OrdersDatabase.instance.upsertProduct(
          id: p.id,
          name: p.name,
          price: p.price,
          category: p.category,
          imagePath: p.imagePath,
          discountPercent: p.discountPercent,
        );
      }
    }
    notifyListeners();
  }

  Future<void> applyCategoryDiscount(String category, double percent) async {
    final safe = percent.clamp(0.0, 90.0);
    for (final p in products) {
      if (p.category.toLowerCase() == category.toLowerCase()) {
        p.discountPercent = safe;
        await OrdersDatabase.instance.upsertProduct(
          id: p.id,
          name: p.name,
          price: p.price,
          category: p.category,
          imagePath: p.imagePath,
          discountPercent: p.discountPercent,
        );
      }
    }
    notifyListeners();
  }

  List<StoreProduct> productsByCategory(String category) {
    if (category == 'All Categories' || category == 'Offers & Promos') {
      return products;
    }
    return products
        .where((p) => p.category.toLowerCase() == category.toLowerCase())
        .toList();
  }

  /// يرجع false إذا المستخدم مش مسجّل دخول
  bool addToCart(StoreProduct product) {
    if (!isLoggedIn) return false;
    final idx = cart.indexWhere((item) => item.product.id == product.id);
    if (idx >= 0) {
      cart[idx].quantity++;
    } else {
      cart.add(CartItem(product: product));
    }
    notifyListeners();
    return true;
  }

  /// يرجع false إذا المستخدم مش مسجّل دخول
  bool addCustomItemToCart({
    required String id,
    required String name,
    required double price,
    required String category,
    String imagePath = 'images/panner.jpg',
  }) {
    if (!isLoggedIn) return false;
    final idx = cart.indexWhere((item) => item.product.id == id);
    if (idx >= 0) {
      cart[idx].quantity++;
      notifyListeners();
      return true;
    }
    cart.add(
      CartItem(
        product: StoreProduct(
          id: id,
          name: name,
          price: price,
          category: category,
          imagePath: imagePath,
        ),
      ),
    );
    notifyListeners();
    return true;
  }

  void removeCartItemAt(int index) {
    if (index >= 0 && index < cart.length) {
      cart.removeAt(index);
      notifyListeners();
    }
  }

  Future<void> completeOrder({
    required String customerName,
    required String phone,
    required String address,
    required String paymentMethod,
  }) async {
    final snapshotItems = List<CartItem>.from(cart);
    final totalVal = cartSubtotal;
    final totalStr = '${totalVal.toStringAsFixed(0)} LYD';
    final itemsText = snapshotItems
        .map((e) => '${e.product.name} (x${e.quantity})')
        .join(', ');
    final summary = '$itemsText | Payment: $paymentMethod';

    final orderId = await OrdersDatabase.instance.insertOrder(
      customerName: customerName.trim().isEmpty
          ? (currentUserName.isEmpty ? 'Customer' : currentUserName)
          : customerName.trim(),
      phone: phone.trim(),
      address: address.trim(),
      totalFormatted: totalStr,
      totalValue: totalVal,
      itemsSummary: summary,
    );

    for (final item in snapshotItems) {
      await OrdersDatabase.instance.upsertProduct(
        id: item.product.id,
        name: item.product.name,
        price: item.product.price,
        category: item.product.category,
        imagePath: item.product.imagePath,
        discountPercent: item.product.discountPercent,
      );
      await OrdersDatabase.instance.insertOrderItem(
        orderId: orderId,
        productId: item.product.id,
        quantity: item.quantity,
        unitPrice: item.product.price,
      );
    }

    cart.clear();
    await refreshOrdersCount();
  }
}