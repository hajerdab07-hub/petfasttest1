import 'package:flutter/material.dart';
import '../components/petfast_widgets.dart';
import '../services/store_controller.dart';
import 'cart_screen.dart';

class BundlesScreen extends StatefulWidget {
  final StoreController store;

  const BundlesScreen({super.key, required this.store});

  @override
  State<BundlesScreen> createState() => _BundlesScreenState();
}

class _BundlesScreenState extends State<BundlesScreen> {
  static const List<List<String>> _bundles = [
    [
      'X6 Sheba Filets Selection (X2 Chicken , X2 Fish And X2 Chicken & Shrimp ) 6*60 g',
      '-5%',
      '1,794 LYD',
      '1,699 LYD',
      'images/bundle_sheba.png',
      'Bundles',
    ],
    [
      'X4 Gourmet Revelations Chunks In Jelly With Chicken In Jelly 1Pcs 57 G',
      '-11%',
      '900 LYD',
      '800 LYD',
      'images/bundle_gourmet.png',
      'Bundles',
    ],
    [
      'Buy 10 + Get 1 Free Queen Heart Super premium Wet Food For Adult Cat With Tuna 85 G',
      '-9%',
      '440 LYD',
      '400 LYD',
     'images/bundle_queen.png',
      'Bundles',
    ],
    [
      'Puppy Starter Care & Nutrition Bundle (Dry Food + Wipes + Chew Toy)',
      '-15%',
      '650 LYD',
      '550 LYD',
      'images/bundle_puppy.png',
      'Bundles',
    ],
  ];

  String _sortBy = 'Best selling';
  final Set<String> _favorites = {};

  @override
  Widget build(BuildContext context) {
    final list = List<List<String>>.from(_bundles);
    if (_sortBy == 'Price: Low to High') {
      list.sort(
        (a, b) => StoreController.parsePrice(a[3])
            .compareTo(StoreController.parsePrice(b[3])),
      );
    } else if (_sortBy == 'Price: High to Low') {
      list.sort(
        (a, b) => StoreController.parsePrice(b[3])
            .compareTo(StoreController.parsePrice(a[3])),
      );
    }

    return AnimatedBuilder(
      animation: widget.store,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: const Color(0xFF0A2E46),
            foregroundColor: const Color(0xFF9CE83B),
            title: PetfastWidgets.logoTitle(),
            centerTitle: true,
            actions: [
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CartScreen(store: widget.store)),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      const Icon(
                        Icons.shopping_cart_outlined,
                        color: Color(0xFF9CE83B),
                        size: 26,
                      ),
                      Positioned(
                        top: 6,
                        right: -7,
                        child: Container(
                          width: 17,
                          height: 17,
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
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                const Row(
                  children: [
                    Text(
                      'Home',
                      style: TextStyle(color: Color(0xFF6B7280), fontSize: 13),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6),
                      child: Text(
                        '›',
                        style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
                      ),
                    ),
                    Text(
                      'Saving Bundles',
                      style: TextStyle(color: Color(0xFF6B7280), fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF072B3A), Color(0xFF0E475C)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 6,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Petfast',
                                  style: TextStyle(
                                    color: Color(0xFF9CE83B),
                                    fontSize: 22,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Icon(Icons.pets, color: Color(0xFF9CE83B), size: 16),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                'images/bundle_banner.png',
                                height: 100,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  height: 100,
                                  color: const Color(0xFF13556D),
                                  alignment: Alignment.center,
                                  child: const Icon(
                                    Icons.inventory_2,
                                    color: Color(0xFF9CE83B),
                                    size: 40,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        flex: 5,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '15%',
                              style: TextStyle(
                                color: Color(0xFF9CE83B),
                                fontSize: 42,
                                height: 1.0,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Save up to\nBy Bundels',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                height: 1.25,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'petfast.shop',
                              style: TextStyle(
                                color: Color(0xFFB8D8E8),
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Bundles',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0A2E46),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.tune, size: 18, color: Color(0xFF0A2E46)),
                        SizedBox(width: 6),
                        Text(
                          'FILTER',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0A2E46),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${list.length} items',
                      style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFD1D5DB)),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _sortBy,
                          isDense: true,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF374151),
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
                          onChanged: (val) {
                            if (val != null) setState(() => _sortBy = val);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: list.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 18,
                    childAspectRatio: 0.56,
                  ),
                  itemBuilder: (_, index) {
                    final row = list[index];
                    final title = row[0];
                    final discount = row[1];
                    final oldPrice = row[2];
                    final price = row[3];
                    final imgPath = row[4];
                    final tag = row[5];
                    final isFav = _favorites.contains(title);

                    return Column(
                      children: [
                        Stack(
                          children: [
                            Container(
                              height: 120,
                              width: double.infinity,
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF9FAFB),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFFE5E7EB)),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.asset(
                                  imgPath,
                                  fit: BoxFit.contain,
                                  errorBuilder: (_, __, ___) => const Icon(
                                    Icons.inventory_2,
                                    size: 40,
                                    color: Color(0xFF0A2E46),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 6,
                              left: 6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF9CE83B),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  discount,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF0A2E46),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () => setState(() {
                                if (isFav) {
                                  _favorites.remove(title);
                                } else {
                                  _favorites.add(title);
                                }
                              }),
                              child: Container(
                                width: 36,
                                height: 36,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF9CE83B),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  isFav ? Icons.favorite : Icons.favorite_border,
                                  size: 18,
                                  color: const Color(0xFF0A2E46),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            GestureDetector(
                              onTap: () {
                                widget.store.addCustomItemToCart(
                                  id: 'bundle_$index',
                                  name: title,
                                  price: StoreController.parsePrice(price),
                                  category: tag,
                                  imagePath: imgPath,
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('تمت إضافة $title إلى السلة'),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                              child: Container(
                                width: 36,
                                height: 36,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF9CE83B),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.add,
                                  size: 20,
                                  color: Color(0xFF0A2E46),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Expanded(
                          child: Text(
                            title,
                            textAlign: TextAlign.center,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              height: 1.3,
                              color: Color(0xFF374151),
                            ),
                          ),
                        ),
                        Text(
                          oldPrice,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF9CA3AF),
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          price,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFFFF6A00),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}