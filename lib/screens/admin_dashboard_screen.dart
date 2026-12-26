import 'package:flutter/material.dart';
import '../models/store_product.dart';
import '../services/store_controller.dart';
import 'login_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  final StoreController store;
  const AdminDashboardScreen({super.key, required this.store});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  static const Color navy = Color(0xFF0A2E46);
  static const Color lime = Color(0xFF9CE83B);
  static const Color surfaceBg = Color(0xFFF6F7F9);

  static const List<String> _categories = [
    'Dog',
    'Cat',
    'Bird',
    'Fish',
    'Small Pets',
    'Pharmacy',
  ];

  static const List<String> _presetImages = [
    'images/dog.jpg',
    'images/cat.jpg',
    'images/bird.jpg',
    'images/fish.jpg',
    'images/small_pet.jpg',
    'images/pharmacy.jpg',
    'images/logo.jpg.jpg',
  ];

  @override
  void initState() {
    super.initState();
    widget.store.refreshOrdersCount();
  }

  void _openProductDialog({StoreProduct? existing}) {
    final isEditing = existing != null;
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final priceCtrl = TextEditingController(
      text: existing != null ? existing.price.toStringAsFixed(0) : '',
    );
    final discountCtrl = TextEditingController(
      text: existing != null ? existing.discountPercent.toStringAsFixed(0) : '0',
    );
    final imageCtrl = TextEditingController(
      text: existing?.imagePath ?? _presetImages.first,
    );
    String selectedCategory = existing?.category ?? _categories.first;
    if (!_categories.contains(selectedCategory)) {
      selectedCategory = _categories.first;
    }

    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(
            isEditing ? 'Edit Product' : 'Add New Product',
            style: const TextStyle(color: navy, fontWeight: FontWeight.w800),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Product Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Price (LYD)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: discountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Discount (%)  0 - 90',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: selectedCategory,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    border: OutlineInputBorder(),
                  ),
                  items: _categories
                      .map(
                        (cat) => DropdownMenuItem(value: cat, child: Text(cat)),
                      )
                      .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setDialogState(() => selectedCategory = val);
                    }
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _presetImages.contains(imageCtrl.text)
                      ? imageCtrl.text
                      : _presetImages.first,
                  decoration: const InputDecoration(
                    labelText: 'Quick Image Pick',
                    border: OutlineInputBorder(),
                  ),
                  items: _presetImages
                      .map(
                        (path) => DropdownMenuItem(
                          value: path,
                          child: Text(path.replaceAll('images/', '')),
                        ),
                      )
                      .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setDialogState(() => imageCtrl.text = val);
                    }
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: imageCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Image Path (asset)',
                    hintText: 'images/dog.jpg',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel', style: TextStyle(color: navy)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: lime,
                foregroundColor: navy,
              ),
              onPressed: () {
                final name = nameCtrl.text.trim();
                final price = double.tryParse(priceCtrl.text.trim()) ?? 0.0;
                final discount = (double.tryParse(discountCtrl.text.trim()) ?? 0.0)
                    .clamp(0.0, 90.0);
                final imagePath = imageCtrl.text.trim().isEmpty
                    ? _presetImages.first
                    : imageCtrl.text.trim();

                if (name.isEmpty || price <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('أدخلي اسم المنتج وسعراً صحيحاً أكبر من 0'),
                    ),
                  );
                  return;
                }

                if (isEditing) {
                  widget.store.updateProduct(
                    existing.copyWith(
                      name: name,
                      price: price,
                      category: selectedCategory,
                      imagePath: imagePath,
                      discountPercent: discount,
                    ),
                  );
                } else {
                  widget.store.addProduct(
                    StoreProduct(
                      id: 'p_${DateTime.now().millisecondsSinceEpoch}',
                      name: name,
                      price: price,
                      category: selectedCategory,
                      imagePath: imagePath,
                      discountPercent: discount,
                    ),
                  );
                }
                Navigator.pop(ctx);
              },
              child: Text(isEditing ? 'Save Changes' : 'Add Product'),
            ),
          ],
        ),
      ),
    );
  }

  void _openCategoryDiscountDialog() {
    String selectedCategory = _categories.first;
    final percentCtrl = TextEditingController(text: '15');

    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text(
            'Category Discount',
            style: TextStyle(color: navy, fontWeight: FontWeight.w800),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: _categories
                    .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    setDialogState(() => selectedCategory = val);
                  }
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: percentCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Discount (%)  0 - 90',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel', style: TextStyle(color: navy)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: lime,
                foregroundColor: navy,
              ),
              onPressed: () {
                final percent = double.tryParse(percentCtrl.text.trim()) ?? 0.0;
                widget.store.applyCategoryDiscount(selectedCategory, percent);
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'تم تطبيق خصم ${percent.clamp(0, 90).toStringAsFixed(0)}% على قسم $selectedCategory',
                    ),
                  ),
                );
              },
              child: const Text('Apply'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: navy.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: navy, size: 22),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: navy,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.store,
      builder: (context, _) {
        final store = widget.store;
        return Scaffold(
          backgroundColor: surfaceBg,
          appBar: AppBar(
            backgroundColor: navy,
            foregroundColor: Colors.white,
            title: const Text(
              'Dashboard',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                tooltip: 'Sign Out',
                icon: const Icon(Icons.logout_rounded),
                onPressed: () {
                  store.signOut();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LoginScreen(store: store),
                    ),
                    (route) => false,
                  );
                },
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: lime,
            foregroundColor: navy,
            onPressed: () => _openProductDialog(),
            icon: const Icon(Icons.add),
            label: const Text(
              'Add Product',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
            children: [
              Row(
                children: [
                  _statCard(
                    icon: Icons.visibility_outlined,
                    label: 'Visitors',
                    value: '${store.visitorsCount}',
                  ),
                  const SizedBox(width: 10),
                  _statCard(
                    icon: Icons.receipt_long_outlined,
                    label: 'Orders',
                    value: '${store.savedOrdersCount}',
                  ),
                  const SizedBox(width: 10),
                  _statCard(
                    icon: Icons.payments_outlined,
                    label: 'Sales (LYD)',
                    value: store.totalSalesAmount.toStringAsFixed(0),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Monthly Sales Target',
                          style: TextStyle(
                            color: navy,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          '${store.salesPercentage.toStringAsFixed(0)}%',
                          style: const TextStyle(
                            color: navy,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: store.salesPercentage / 100.0,
                        minHeight: 10,
                        backgroundColor: const Color(0xFFE2E8F0),
                        valueColor: const AlwaysStoppedAnimation<Color>(lime),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Products (${store.products.length})',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: navy,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _openCategoryDiscountDialog,
                    icon: const Icon(Icons.local_offer_outlined, color: navy),
                    label: const Text(
                      'Category Discount',
                      style: TextStyle(
                        color: navy,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ...store.products.map(
                (product) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: navy.withValues(alpha: 0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        product.imagePath,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 56,
                          height: 56,
                          color: const Color(0xFFE2E8F0),
                          child: const Icon(Icons.pets, color: navy),
                        ),
                      ),
                    ),
                    title: Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: navy,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    subtitle: Text(
                      product.hasDiscount
                          ? '${product.category} • ${product.formattedEffectivePrice} (${product.discountBadgeText} off ${product.formattedOriginalPrice})'
                          : '${product.category} • ${product.formattedOriginalPrice}',
                      style: const TextStyle(fontSize: 12.5),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Edit / Discount',
                          icon: const Icon(Icons.edit_outlined, color: navy),
                          onPressed: () => _openProductDialog(existing: product),
                        ),
                        IconButton(
                          tooltip: 'Delete',
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.redAccent,
                          ),
                          onPressed: () {
                            store.deleteProduct(product.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('تم حذف "${product.name}"'),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}