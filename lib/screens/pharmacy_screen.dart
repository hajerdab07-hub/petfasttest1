import 'package:flutter/material.dart';
import '../components/petfast_widgets.dart';
import '../services/store_controller.dart';
import 'cart_screen.dart';

class PharmacyScreen extends StatelessWidget {
  final StoreController store;

  const PharmacyScreen({super.key, required this.store});

  static const _subCategories = [
    ['Flea & Tick', Icons.bug_report],
    ['Vitamins &\nSupplements', Icons.medication],
    ['Heartworm &\nDewormers', Icons.vaccines],
    ['Ear & Eye\nCare', Icons.visibility],
    ['Skin & Coat\nCare', Icons.spa],
    ['Prescription\nFood', Icons.pets],
    ['Dental\nCare', Icons.health_and_safety],
    ['Medical\nTool', Icons.medical_services],
  ];

  Widget _petCircle({
    required BuildContext context,
    required String label,
    required String imagePath,
    required IconData fallbackIcon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 100,
        child: Column(
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: const BoxDecoration(
                color: Color(0xFFF6C6E8),
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => Icon(
                    fallbackIcon,
                    size: 40,
                    color: const Color(0xFF0A2E46),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF0A2E46),
                fontSize: 13,
                fontWeight: FontWeight.w800,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A2E46),
        foregroundColor: Colors.white,
        title: PetfastWidgets.logoTitle(),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: Color(0xFF9CE83B),
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CartScreen(store: store)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  colors: [Color(0xFF0A2E46), Color(0xFF144E68)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Petfast.',
                          style: TextStyle(
                            color: Color(0xFF9CE83B),
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          '#1 Pharmacy',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            height: 1.15,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Your Complete Health and Wellness Destination',
                          style: TextStyle(
                            color: Color(0xFFE5E7EB),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 78,
                    height: 78,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.local_pharmacy,
                      color: Color(0xFF9CE83B),
                      size: 42,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _subCategories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.92,
              ),
              itemBuilder: (_, index) {
                final title = _subCategories[index][0] as String;
                final icon = _subCategories[index][1] as IconData;
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PharmacyProductsScreen(
                        store: store,
                        mode: 'all',
                        pageTitle: title.replaceAll('\n', ' '),
                      ),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6C6E8),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          title,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Color(0xFF0A2E46),
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            icon,
                            color: const Color(0xFF0A2E46),
                            size: 26,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 28),
            const Text(
              'Pharmacy: Shop by Pet',
              style: TextStyle(
                color: Color(0xFF0A2E46),
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _petCircle(
                  context: context,
                  label: 'Dog\nPharamacy',
                  imagePath: 'images/dog.jpg',
                  fallbackIcon: Icons.pets,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PharmacyProductsScreen(
                        store: store,
                        mode: 'dog',
                        pageTitle: 'Dog Pharmacy',
                      ),
                    ),
                  ),
                ),
                _petCircle(
                  context: context,
                  label: 'Cat Pharmacy',
                  imagePath: 'images/cat.jpg',
                  fallbackIcon: Icons.favorite,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PharmacyProductsScreen(
                        store: store,
                        mode: 'cat',
                        pageTitle: 'Cat Pharmacy',
                      ),
                    ),
                  ),
                ),
                _petCircle(
                  context: context,
                  label: 'Shop All\nPharmacy',
                  imagePath: 'images/pharmacy.jpg',
                  fallbackIcon: Icons.medical_services,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PharmacyProductsScreen(
                        store: store,
                        mode: 'all',
                        pageTitle: 'All Pharmacy',
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class PharmacyProductsScreen extends StatefulWidget {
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
  State<PharmacyProductsScreen> createState() => _PharmacyProductsScreenState();
}

class _PharmacyProductsScreenState extends State<PharmacyProductsScreen> {
  String _searchQuery = '';

  static const _dogItems = [
    [
      'Shoo Flea & Tick Dog Wipes Woodland Harmony 50XL Wipes',
      '110 LYD',
      'Flea & Tick',
      'images/dog.jpg',
    ],
    [
      'Shoo Flea & Tick Dog Wipes Citrus Burst 50XL Wipes',
      '110 LYD',
      'Flea & Tick',
      'images/dog.jpg',
    ],
    [
      'Shoo Flea & Tick Dog Wipes Morning Freshness 50XL Wipes',
      '110 LYD',
      'Flea & Tick',
      'images/dog.jpg',
    ],
    [
      'Shoo Flea & Tick Dog Wipes Floral Bliss 50XL Wipes',
      '110 LYD',
      'Flea & Tick',
      'images/dog.jpg',
    ],
    [
      'Primigo A-Z Plus Multivitamin Beef Flavor Chewable',
      '240 LYD',
      'Vitamins & Supplements',
      'images/pharmacy.jpg',
    ],
    [
      'Virbac EpiOtic Ear Drops Suspension for Dogs 10ml',
      '195 LYD',
      'Ear & Eye Care',
      'images/pharmacy.jpg',
    ],
  ];

  static const _catItems = [
    [
      'Primigo Boost Feline Immunity Booster Salmon Paste 30ml',
      '550 LYD',
      'Vitamins & Supplements',
      'images/cat.jpg',
    ],
    ['Pet Feeding Kit', '150 LYD', 'Medical Tool', 'images/pharmacy.jpg'],
    ['Pet Nursing Bottle 150ml', '140 LYD', 'Medical Tool', 'images/pharmacy.jpg'],
    [
      'Candioli Renal P Paste Renal and Urinary Supplement 15ml',
      '320 LYD',
      'Prescription Food',
      'images/cat.jpg',
    ],
    [
      'Wolverine Go-Blot Anti Fungal Spray for Pet 50ml',
      '150 LYD',
      'Skin & Coat Care',
      'images/pharmacy.jpg',
    ],
    [
      'Wolverine Airome Odor Spray 450ml',
      '120 LYD',
      'Skin & Coat Care',
      'images/pharmacy.jpg',
    ],
  ];

  @override
  Widget build(BuildContext context) {
    final baseList = widget.mode == 'dog'
        ? _dogItems
        : widget.mode == 'cat'
            ? _catItems
            : [..._dogItems, ..._catItems];

    final filtered = baseList.where((item) {
      if (_searchQuery.trim().isEmpty) return true;
      return item[0].toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item[2].toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return AnimatedBuilder(
      animation: widget.store,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: const Color(0xFF0A2E46),
            foregroundColor: Colors.white,
            title: Text(widget.pageTitle),
            centerTitle: true,
            actions: [
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CartScreen(store: widget.store),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Icon(
                        Icons.shopping_cart_outlined,
                        color: Color(0xFF9CE83B),
                        size: 26,
                      ),
                      Positioned(
                        top: 6,
                        right: 0,
                        child: Container(
                          width: 16,
                          height: 16,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: Color(0xFFD9E82B),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${widget.store.cartCount}',
                            style: const TextStyle(
                              color: Color(0xFF0A2E46),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          body: Column(
            children: [
              Container(
                color: const Color(0xFF0A2E46),
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
                child: Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          onChanged: (val) => setState(() => _searchQuery = val),
                          decoration: const InputDecoration(
                            hintText: 'Search for items',
                            hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 11,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 48,
                        height: 44,
                        decoration: const BoxDecoration(
                          color: Color(0xFF9CE83B),
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(8),
                            bottomRight: Radius.circular(8),
                          ),
                        ),
                        child: const Icon(
                          Icons.search,
                          color: Color(0xFF0A2E46),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.pageTitle,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF0A2E46),
                      ),
                    ),
                    Text(
                      '${filtered.length} items',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF4B5563),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? const Center(
                        child: Text(
                          'لا توجد منتجات مطابقة',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        itemCount: filtered.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 14,
                          childAspectRatio: 0.56,
                        ),
                        itemBuilder: (_, index) {
                          final prod = filtered[index];
                          final prodName = prod[0];
                          final prodPrice = prod[1];
                          final prodTag = prod[2];
                          final prodImg = prod[3];

                          return Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF9FAFB),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFE5E7EB)),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    prodImg,
                                    height: 64,
                                    width: double.infinity,
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) => Container(
                                      height: 64,
                                      color: const Color(0xFFF3F4F6),
                                      child: const Icon(
                                        Icons.medication,
                                        color: Color(0xFF0A2E46),
                                      ),
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    widget.store.addCustomItemToCart(
                                      id: 'pharm_${widget.mode}_$index',
                                      name: prodName,
                                      price: StoreController.parsePrice(prodPrice),
                                      category: prodTag,
                                      imagePath: prodImg,
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('تمت إضافة $prodName إلى السلة'),
                                        duration: const Duration(seconds: 1),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: 34,
                                    height: 34,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF9CE83B),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.add,
                                      color: Color(0xFF0A2E46),
                                      size: 20,
                                    ),
                                  ),
                                ),
                                Text(
                                  prodName,
                                  textAlign: TextAlign.center,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF0A2E46),
                                    height: 1.2,
                                  ),
                                ),
                                Text(
                                  prodPrice,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF0A2E46),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}