import 'package:flutter/material.dart';
import '../models/store_product.dart';
import '../services/store_controller.dart';
import 'cart_screen.dart';
import 'login_screen.dart';

class CategoryProductsScreen extends StatefulWidget {
  final StoreController store;
  final String category;
  final Color? themeColor;

  const CategoryProductsScreen({
    super.key,
    required this.store,
    required this.category,
    this.themeColor,
  });

  @override
  State<CategoryProductsScreen> createState() => _CategoryProductsScreenState();
}

class _CategoryProductsScreenState extends State<CategoryProductsScreen> {
  static const Color navy = Color(0xFF0A2E46);
  static const Color lime = Color(0xFF9CE83B);
  static const Color surfaceBg = Color(0xFFF6F7F9);

  final Set<String> _favoriteIds = <String>{};
  String _sortBy = 'Best selling';

  Color get _accentColor => widget.themeColor ?? lime;

  @override
  void initState() {
    super.initState();
    widget.store.addListener(_onStoreChanged);
  }

  @override
  void dispose() {
    widget.store.removeListener(_onStoreChanged);
    super.dispose();
  }

  void _onStoreChanged() {
    if (mounted) setState(() {});
  }

  double _calculatePrice(StoreProduct product) {
    final safeDiscount = product.discountPercent.clamp(0.0, 90.0);
    return product.price * (1.0 - (safeDiscount / 100.0));
  }

  void _toggleFavorite(String productId) {
    setState(() {
      if (_favoriteIds.contains(productId)) {
        _favoriteIds.remove(productId);
      } else {
        _favoriteIds.add(productId);
      }
    });
  }

  void _handleAddToCart(StoreProduct product) {
    final added = widget.store.addToCart(product);
    if (!added) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('الرجاء تسجيل الدخول أولاً للإضافة للسلة'),
        ),
      );
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => LoginScreen(store: widget.store),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تمت إضافة "${product.name}" إلى السلة'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  List<StoreProduct> _getSortedProducts() {
    final list = List<StoreProduct>.from(
      widget.store.productsByCategory(widget.category),
    );
    if (_sortBy == 'Price: Low to High') {
      list.sort((a, b) => _calculatePrice(a).compareTo(_calculatePrice(b)));
    } else if (_sortBy == 'Price: High to Low') {
      list.sort((a, b) => _calculatePrice(b).compareTo(_calculatePrice(a)));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final items = _getSortedProducts();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: Text(
          widget.category,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CartScreen(store: widget.store),
                ),
              );
            },
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_cart_outlined, color: Colors.white),
                if (widget.store.cartCount > 0)
                  Positioned(
                    right: -6,
                    top: -6,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: _accentColor,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${widget.store.cartCount}',
                        style: const TextStyle(
                          color: navy,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // بانر القسم بلون themeColor زي تصميمك الأصلي
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: _accentColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${widget.category.toUpperCase()} PARADISE',
                  style: TextStyle(
                    color: _accentColor == navy ? lime : navy,
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                  ),

                ),
                const SizedBox(height: 4),
                Text(
                  'We have everything your ${widget.category} needs',
                  style: const TextStyle(
                    color: navy,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          // شريط عدد المنتجات والترتيب
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB))),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${items.length} items',
                  style: const TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.black54,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                DropdownButton<String>(
                  value: _sortBy,
                  underline: const SizedBox.shrink(),
                  style: const TextStyle(
                    color: navy,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Best selling',
                      child: Text('Best selling'),
                    ),
                    DropdownMenuItem(
                      value: 'Price: Low to High',
                      child: Text('Price: Low to High'),
                    ),
                    DropdownMenuItem(
                      value: 'Price: High to Low',
                      child: Text('Price: High to Low'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _sortBy = value);
                    }
                  },
                ),
              ],
            ),
          ),

          // شبكة المنتجات المربعة
          Expanded(
            child: items.isEmpty
                ? const Center(
                    child: Text(
                      'لا توجد منتجات في هذا القسم حالياً',
                      style: TextStyle(color: navy, fontWeight: FontWeight.w700),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: items.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.63,
                    ),
                    itemBuilder: (context, index) {
                      final product = items[index];
                      final isFav = _favoriteIds.contains(product.id);
                      final hasDiscount = product.discountPercent > 0;
                      final displayPrice = _calculatePrice(product);

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // صندوق صورة المنتج المربع
                          Expanded(
                            child: Stack(
                              children: [
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: surfaceBg,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: const Color(0xFFE5E7EB),
                                    ),
                                  ),
                                  padding: const EdgeInsets.all(10),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      product.imagePath,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => const Icon(
                                        Icons.pets,
                                        size: 48,
                                        color: navy,
                                      ),
                                    ),
                                  ),
                                ),
                                if (hasDiscount)
                                  Positioned(
                                    top: 8,
                                    left: 8,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: _accentColor,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        '-${product.discountPercent.toStringAsFixed(0)}%',
                                        style: const TextStyle(
                                          color: navy,
                                          fontWeight: FontWeight.w900,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),

                          // أزرار القلب والسلة الدائرية
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _CircleActionButton(
                                color: _accentColor,
                                icon: isFav
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                                                iconColor: isFav
                                    ? Colors.redAccent
                                    : (_accentColor == navy ? lime : navy),
                                onTap: () => _toggleFavorite(product.id),
                              ),
                              const SizedBox(width: 12),
                              _CircleActionButton(
                                color: _accentColor,
                                icon: Icons.add_shopping_cart_outlined,
                               iconColor: _accentColor == navy ? lime : navy,
                                onTap: () => _handleAddToCart(product),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),

                          // اسم المنتج
                          Text(
                            product.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: navy,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 4),

                          // السعر
                          Text(
                            '${displayPrice.toStringAsFixed(0)} LYD',
                            style: const TextStyle(
                              color: navy,
                              fontWeight: FontWeight.w900,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _CircleActionButton extends StatelessWidget {
  final Color color;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _CircleActionButton({
    required this.color,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 42,
          height: 42,
          child: Icon(icon, color: iconColor, size: 21),
        ),
      ),
    );
  }
}