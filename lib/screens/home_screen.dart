import 'package:flutter/material.dart';
import '../components/petfast_widgets.dart';
import '../services/store_controller.dart';
import 'admin_dashboard_screen.dart';
import 'bundles_screen.dart';
import 'cart_screen.dart';
import 'category_products_screen.dart';
import 'login_screen.dart';
import 'pharmacy_screen.dart';
import 'saved_orders_screen.dart';

class _SubCategoryItem {
  final String label;
  final String imagePath;
  final bool isBrand;

  const _SubCategoryItem(this.label, this.imagePath, {this.isBrand = false});
}

class _BrandCardItem {
  final String name;
  final String subtitle;
  final String category;
  final Color bgColor;
  final Color textColor;
  final IconData icon;

  const _BrandCardItem({
    required this.name,
    required this.subtitle,
    required this.category,
    required this.bgColor,
    required this.textColor,
    required this.icon,
  });
}

class HomeScreen extends StatefulWidget {
  final StoreController store;

  const HomeScreen({super.key, required this.store});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const Color navy = Color(0xFF0A2E46);
  static const Color lime = Color(0xFF9CE83B);
  static const Color pinkBanner = Color(0xFFF4A7D3);

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _openScreen(Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  void _showAboutDialog() {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('About Petfast', style: TextStyle(color: navy)),
        content: const Text(
          'Petfast pet store app built with OOP architecture, SQLite orders, and Dashboard.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: navy)),
          ),
        ],
      ),
    );
  }

  Widget _emptyNewPetPage(String sectionTitle, Color accentColor) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: Text(sectionTitle),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.pets,
              size: 56,
              color: accentColor == navy ? lime : navy,
            ),
            const SizedBox(height: 12),
            Text(
              sectionTitle,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: navy,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _petCircle(
    String name,
    Color bgColor,
    String imagePath,
    IconData fallbackIcon,
  ) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CategoryProductsScreen(
            store: widget.store,
            category: name,
            themeColor: bgColor,
          ),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 102,
            height: 102,
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: ClipOval(
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Icon(
                  fallbackIcon,
                  size: 46,
                  color: name == 'Cat' ? Colors.white : navy,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: navy,
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickTab(String title, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          height: 54,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: lime,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF0A2E46),
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _bestSellerAndEssentialsSection() {
    return Column(
      children: [
        const Divider(color: lime, thickness: 1.2),
        const SizedBox(height: 18),
        const Text(
          'Best Seller',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: navy),
        ),
        const SizedBox(height: 4),
        const Text(
          'In One Scroll. No More Digging',
          style: TextStyle(fontSize: 14, color: Color(0xFF0A2E46)),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CategoryProductsScreen(
                        store: widget.store,
                        category: 'Dog',
                        themeColor: lime,
                      ),
                    ),
                  ),
                  child: SizedBox(
                    height: 92,
                    child: Stack(
                      alignment: Alignment.bottomLeft,
                      children: [
                        Container(
                          height: 76,
                          margin: const EdgeInsets.only(left: 28),
                          padding: const EdgeInsets.only(left: 44, right: 8),
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: lime,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Text(
                            'Shop Dog\nBest Seller',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF0A2E46),
                              height: 1.15,
                            ),
                          ),
                        ),
                        Image.asset(
                          'images/best_dog.png',
                          height: 90,
                          width: 72,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CategoryProductsScreen(
                        store: widget.store,
                        category: 'Cat',
                        themeColor: navy,
                      ),
                    ),
                  ),
                  child: SizedBox(
                    height: 92,
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          height: 76,
                          margin: const EdgeInsets.only(right: 28),
                          padding: const EdgeInsets.only(left: 12, right: 42),
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: const Color(0xFF0A2E46),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Text(
                            'Shop Cat\nBest Seller',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              height: 1.15,
                            ),
                          ),
                        ),
                        Image.asset(
                          'images/best_cat.png',
                          height: 90,
                          width: 72,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Divider(color: lime, thickness: 1.2),
        const SizedBox(height: 18),
        const Text(
          'New pet in the family?',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: navy),
        ),
        const SizedBox(height: 4),
        const Text(
          'Visit our one-stop shop for a smooth start',
          style: TextStyle(fontSize: 14, color: navy),
        ),
        const SizedBox(height: 18),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => _emptyNewPetPage('Puppy Essentials', lime),
              ),
            ),
            child: SizedBox(
              height: 148,
              child: Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  Container(
                    height: 124,
                    width: double.infinity,
                    padding: const EdgeInsets.only(left: 145, right: 16),
                    decoration: BoxDecoration(
                      color: lime,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Puppy\nEssentials',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.w900,
                            color: navy,
                            height: 1.08,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'WE HAVE EVERY THING YOU NEED',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            color: navy,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Image.asset(
                      'images/puppy_essentials.png',
                      height: 146,
                      width: 130,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => _emptyNewPetPage('Kitten Essentials', navy),
              ),
            ),
            child: SizedBox(
              height: 148,
              child: Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  Container(
                    height: 124,
                    width: double.infinity,
                    padding: const EdgeInsets.only(left: 145, right: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF07465D),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kitten\nEssentials',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.w900,
                            color: lime,
                            height: 1.08,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'WE HAVE EVERY THING YOU NEED',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Image.asset(
                      'images/kitten_essentials.png',
                      height: 146,
                      width: 130,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                  ),
                ],
              ),
            ),          ),
        ),
        const SizedBox(height: 24),
        const Divider(color: lime, thickness: 1.2),
        const SizedBox(height: 14),
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => BundlesScreen(store: widget.store)),
          ),
          child: const Text(
            'Save on Bundles and More',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: navy),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryBannerAndGrid({
    required String title,
    required String subtitle,
    required Color bgColor,
    required Color titleColor,
    required Color subtitleColor,
    required String cutoutImage,
    required String fallbackBannerImage,
    required List<_SubCategoryItem> items,
    required VoidCallback onBannerTap,
    required ValueChanged<_SubCategoryItem> onItemTap,
  }) {
    final bool isDark = bgColor == navy;
    final Color labelColor = isDark ? Colors.white : navy;

    return Column(
      children: [
        GestureDetector(
          onTap: onBannerTap,
          child: SizedBox(
            height: 162,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  height: 140,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.only(left: 148, right: 14),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: titleColor,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          height: 1.05,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: subtitleColor,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 8,
                  bottom: 0,
                  child: SizedBox(
                    width: 132,
                    height: 160,
                    child: Image.asset(
                      cutoutImage,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.asset(
                          fallbackBannerImage,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.pets,
                            size: 56,
                            color: titleColor.withValues(alpha: 0.55),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.90,
          ),
          itemBuilder: (_, index) {
            final item = items[index];
            return GestureDetector(
              onTap: () => onItemTap(item),
              child: Container(
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.all(8),
                child: item.isBrand
                    ? Center(
                        child: Text(
                          item.label,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: titleColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                            height: 1.15,
                          ),
                        ),
                      )
                    : Column(
                        children: [
                          Text(
                            item.label,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: labelColor,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                item.imagePath,
                                width: double.infinity,
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => Center(
                                  child: Icon(
                                    Icons.pets,
                                    size: 28,
                                    color: titleColor.withValues(alpha: 0.55),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            );
          },
        ),
      ],
    );
  }

  // قسم Shop by Brand / Only at Petfast® الجديد (بديل Other Pets)
  Widget _shopByBrandSection() {
    const brands = [
      _BrandCardItem(
        name: 'Petfast®',
        subtitle: 'Exclusive',
        category: 'All Categories',
        bgColor: navy,
        textColor: lime,
        icon: Icons.verified,
      ),
      _BrandCardItem(
        name: 'Royal\nCanin',
        subtitle: 'Nutrition',
        category: 'Dog',
        bgColor: lime,
        textColor: navy,
        icon: Icons.restaurant,
      ),
      _BrandCardItem(
        name: 'Applaws',
        subtitle: 'Natural',
        category: 'Cat',
        bgColor: pinkBanner,
        textColor: navy,
        icon: Icons.eco,
      ),
      _BrandCardItem(
        name: 'VetCare\nPlus',
        subtitle: 'Pharmacy',
        category: 'Pharmacy',
        bgColor: Color(0xFFEAF2F8),
        textColor: navy,
        icon: Icons.medical_services,
      ),
    ];

    return Column(
      children: [
        const SizedBox(height: 24),
        const Divider(color: lime, thickness: 1.2),
        const SizedBox(height: 16),
        const Text(
          'Shop by Brand',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: navy),
        ),
        const SizedBox(height: 4),
        const Text(
          'Only at Petfast® & top trusted brands',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13.5, color: Color.from(alpha: 1, red: 0.047, green: 0.125, blue: 0.247)),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 112,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: brands.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, index) {
              final brand = brands[index];
              return GestureDetector(
                onTap: () {
                  if (brand.category == 'Pharmacy') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PharmacyScreen(store: widget.store),
                      ),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CategoryProductsScreen(
                          store: widget.store,
                          category: brand.category,
                          themeColor: brand.bgColor,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  width: 122,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: brand.bgColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(brand.icon, color: brand.textColor, size: 22),
                      const SizedBox(height: 6),
                      Text(
                        brand.name,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: TextStyle(
                          color: brand.textColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                          height: 1.05,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        brand.subtitle,
                        style: TextStyle(
                          color: brand.textColor.withValues(alpha: 0.78),
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: navy,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Only at Petfast®',
                      style: TextStyle(
                        color: lime,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Discover exclusive pet essentials & bundles',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: lime,
                  foregroundColor: navy,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BundlesScreen(store: widget.store),
                  ),
                ),
                child: const Text(
                  'Shop Now',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _shopByPetCategoriesSection() {
    const dogItems = [
      _SubCategoryItem('Food', 'images/dog_food.jpg'),
      _SubCategoryItem('Treat', 'images/dog_treat.jpg'),
      _SubCategoryItem('Supplies', 'images/dog_supplies.jpg'),
      _SubCategoryItem('Grooming', 'images/dog_grooming.jpg'),
      _SubCategoryItem('Litter, Boxes\n& Accessories', 'images/dog_cleaning.jpg'),
      _SubCategoryItem('Only at\nPetfast®', 'images/only_petfast.jpg', isBrand: true),
    ];

    const catItems = [
      _SubCategoryItem('Food', 'images/cat_food.jpg'),
      _SubCategoryItem('Treat', 'images/cat_treat.jpg'),
      _SubCategoryItem('Supplies', 'images/cat_supplies.jpg'),
      _SubCategoryItem('Grooming', 'images/cat_grooming.jpg'),
      _SubCategoryItem('Litter, Boxes\n& Accessories', 'images/cat_litter.jpg'),
      _SubCategoryItem('Only at\nPetfast®', 'images/cat_only_petfast.jpg', isBrand: true),
    ];

    const healthItems = [
      _SubCategoryItem('Flea & Tick', 'images/pharm_flea_tick.jpg'),
      _SubCategoryItem('Vitamins &\nSupplements', 'images/pharm_vitamins.jpg'),
      _SubCategoryItem('Heartworm &\nDewormers', 'images/pharm_heartworm.jpg'),
      _SubCategoryItem('Ear & Eye\nCare', 'images/pharm_ear_eye.jpg'),
      _SubCategoryItem('Skin & Coat\nCare', 'images/pharm_skin_coat.jpg'),
      _SubCategoryItem('Prescription\nFood', 'images/pharm_prescription.jpg'),
      _SubCategoryItem('Dental', 'images/pharm_dental.jpg'),
      _SubCategoryItem('Medical', 'images/pharm_medical_tool.jpg'),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        children: [
          const Divider(color: lime, thickness: 1.2),
          const SizedBox(height: 18),
          const Text(
            'Shop By Pet Categories',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: navy),
          ),
          const SizedBox(height: 4),
          const Text(
            'Everything your pet loves, organized just for you',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13.5, color: Color(0xFF374151)),
          ),
          const SizedBox(height: 18),

          // قسم الكلاب
          _buildCategoryBannerAndGrid(
            title: 'DOG\nPARADISE',
            subtitle: 'WE HAVE EVERY THING YOU NEED',
            bgColor: lime,
            titleColor: navy,
            subtitleColor: navy,
            cutoutImage: 'images/dog_cutout.png',
            fallbackBannerImage: 'images/dog_paradise.jpg',
            items: dogItems,
            onBannerTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CategoryProductsScreen(
                  store: widget.store,
                  category: 'Dog',
                  themeColor: lime,
                ),
              ),
            ),
            onItemTap: (item) => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CategoryProductsScreen(
                  store: widget.store,
                  category: item.isBrand ? 'All Categories' : 'Dog',
                  themeColor: lime,
                ),
              ),
            ),
          ),

          const SizedBox(height: 22),

          // قسم القطط
          _buildCategoryBannerAndGrid(
            title: 'CAT\nPARADISE',            subtitle: 'WE HAVE EVERY THING YOU NEED',
            bgColor: navy,
            titleColor: lime,
            subtitleColor: Colors.white70,
            cutoutImage: 'images/cat_cutout.png',
            fallbackBannerImage: 'images/cat_paradise.jpg',
            items: catItems,
            onBannerTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CategoryProductsScreen(
                  store: widget.store,
                  category: 'Cat',
                  themeColor: navy,
                ),
              ),
            ),
            onItemTap: (item) => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CategoryProductsScreen(
                  store: widget.store,
                  category: item.isBrand ? 'All Categories' : 'Cat',
                  themeColor: navy,
                ),
              ),
            ),
          ),

          const SizedBox(height: 22),

          // قسم الصيدلية
          _buildCategoryBannerAndGrid(
            title: 'HEALTH\n& PHARMACY',
            subtitle: 'WE HAVE EVERY THING YOU NEED',
            bgColor: pinkBanner,
            titleColor: navy,
            subtitleColor: navy,
            cutoutImage: 'images/pharmacy_cutout.png',
            fallbackBannerImage: 'images/health_pharmacy.jpg',
            items: healthItems,
            onBannerTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => PharmacyScreen(store: widget.store)),
            ),
            onItemTap: (_) => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PharmacyProductsScreen(
                  store: widget.store,
                  mode: 'all',
                  pageTitle: 'Pharmacy',
                ),
              ),
            ),
          ),

          // القسم الجديد بديل Other Pets
          _shopByBrandSection(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.store,
      builder: (context, _) {
        return Scaffold(
          key: _scaffoldKey,
          drawer: PetfastDrawer(
            onHomeTap: () {},
            onCategoriesTap: () => _openScreen(
              CategoryProductsScreen(
                store: widget.store,
                category: 'All Categories',
                themeColor: lime,
              ),
            ),
            onWishlistTap: () => _openScreen(
              BundlesScreen(store: widget.store),
            ),
            onOrdersTap: () => _openScreen(
              const SavedOrdersScreen(),
            ),
            onProfileTap: () => _openScreen(
              LoginScreen(store: widget.store),
            ),
            onAdminTap: widget.store.isAdmin
                ? () => _openScreen(
                      AdminDashboardScreen(store: widget.store),
                    )
                : null,
            onAboutTap: _showAboutDialog,
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  color: navy,
                  padding: const EdgeInsets.only(
                    top: 44,
                    left: 16,
                    right: 16,
                    bottom: 18,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () => _scaffoldKey.currentState?.openDrawer(),
                            child: const Icon(Icons.menu, color: lime, size: 28),
                          ),
                          PetfastWidgets.logoTitle(),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              GestureDetector(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => LoginScreen(store: widget.store),
                                  ),
                                ),
                                child: const Icon(
                                  Icons.person_outline,
                                  color: lime,
                                  size: 25,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Icon(
                                Icons.favorite_border,
                                color: lime,
                                size: 25,
                              ),
                              const SizedBox(width: 12),
                              GestureDetector(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => CartScreen(store: widget.store),
                                  ),
                                ),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    const Icon(
                                      Icons.shopping_cart_outlined,
                                      color: lime,
                                      size: 25,
                                    ),
                                    Positioned(
                                      top: -6,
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
                                            color: navy,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        height: 46,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Search for items',
                                  hintStyle: TextStyle(
                                    color: Color(0xFF9CA3AF),
                                    fontSize: 15,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 12,
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              width: 52,
                              height: 46,
                              decoration: const BoxDecoration(
                                color: lime,
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(8),
                                  bottomRight: Radius.circular(8),
                                ),
                              ),
                              child: const Icon(Icons.search, color: navy, size: 26),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          'images/panner.jpg',
                          width: double.infinity,
                          height: 185,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: double.infinity,
                            height: 185,
                            color: const Color(0xFFE5E7EB),
                            alignment: Alignment.center,
                            child: const Icon(Icons.pets, size: 48, color: navy),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F3F5),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Hey, Pet Parent!',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: navy,
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: lime,
                                foregroundColor: navy,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 22,
                                  vertical: 10,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => LoginScreen(store: widget.store),
                                ),
                              ),
                              child: const Text(
                                'Sign in',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      _quickTab('Offers &\nPromos', () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CategoryProductsScreen(
                              store: widget.store,
                              category: 'Offers & Promos',
                              themeColor: lime,
                            ),
                          ),
                        );
                      }),
                      const SizedBox(width: 8),
                      _quickTab('#1 Pharmacy', () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PharmacyScreen(store: widget.store),
                          ),
                        );
                      }),
                      const SizedBox(width: 8),
                      _quickTab('Bundles', () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BundlesScreen(store: widget.store),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Shop By Pet',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: navy),
                ),
                const SizedBox(height: 6),
                const Text(
                  'We Have Everything You Need',
                  style: TextStyle(fontSize: 17, color: Color(0xFF1F3A4D)),
                ),
                const SizedBox(height: 22),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      _petCircle('Dog', lime, 'images/dog.jpg', Icons.pets),
                      const SizedBox(width: 18),
                      _petCircle('Cat', navy, 'images/cat.jpg', Icons.favorite),
                      const SizedBox(width: 18),
                      _petCircle(
                        'Bird',
                        const Color(0xFFB8D8E8),
                        'images/bird.jpg',
                        Icons.eco,
                      ),
                      const SizedBox(width: 18),
                      _petCircle(
                        'Fish',
                        const Color(0xFF6EC6F5),
                        'images/fish.jpg',
                        Icons.water_drop,
                      ),
                      const SizedBox(width: 18),
                      _petCircle(
                        'Small Pets',
                        const Color(0xFFE5C87B),
                        'images/small_pet.jpg',
                        Icons.pets,
                      ),
                      const SizedBox(width: 18),
                      _petCircle(
                        'Pharmacy',
                        const Color(0xFFF4A6A6),
                        'images/pharmacy.jpg',
                        Icons.medical_services,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 42),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CategoryProductsScreen(
                          store: widget.store,
                          category: 'All Categories',
                          themeColor: lime,
                        ),
                      ),
                    ),
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF7A00), Color(0xFFE64A00)],
                        ),
                      ),
                      child: const Text(
                        'SHOP ALL CATEGORIES',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                _bestSellerAndEssentialsSection(),
                const SizedBox(height: 22),
                _shopByPetCategoriesSection(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        );
      },
    );
  }
}