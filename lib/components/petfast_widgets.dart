import 'package:flutter/material.dart';

class PetfastWidgets {
  static const Color navy = Color(0xFF0A2E46);
  static const Color lime = Color(0xFF9CE83B);

  static Widget logoTitle({
    double fontSize = 28,
    Color color = const Color(0xFF9CE83B),
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Text(
              'Petfast',
              style: TextStyle(
                color: color,
                fontSize: fontSize,
                fontWeight: FontWeight.w900,
                letterSpacing: -1.1,
                height: 1.0,
                fontFamily: 'sans-serif',
              ),
            ),
            Positioned(
              top: -fontSize * 0.24,
              left: fontSize * 0.43,
              child: Transform.rotate(
                angle: 0.18,
                child: Icon(
                  Icons.pets,
                  size: fontSize * 0.44,
                  color: color,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 1),
        Padding(
          padding: EdgeInsets.only(top: fontSize * 0.46),
          child: Text(
            '®',
            style: TextStyle(
              color: color,
              fontSize: fontSize * 0.30,
              fontWeight: FontWeight.w800,
              height: 1.0,
            ),
          ),
        ),
      ],
    );
  }

  static Widget smartImage(
    String path, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
  }) {
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return Image.network(
        path,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => _imageFallback(width, height),
      );
    }
    return Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, __, ___) => _imageFallback(width, height),
    );
  }

  static Widget _imageFallback(double? width, double? height) {
    return Container(
      width: width,
      height: height,
      color: const Color(0xFFF1F5F9),
      alignment: Alignment.center,
      child: const Icon(
        Icons.pets_rounded,
        color: navy,
        size: 28,
      ),
    );
  }

  static Widget fullBanner({
    required String imagePath,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            smartImage(
              imagePath,
              width: double.infinity,
              height: 155,
              fit: BoxFit.cover,
            ),
            Container(
              width: double.infinity,
              height: 155,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    navy.withValues(alpha: 0.55),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(14),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Explore',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: lime,
                    size: 18,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget primaryButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: lime,
        foregroundColor: navy,
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }
}

class PetfastDrawer extends StatelessWidget {
  final VoidCallback? onHomeTap;
  final VoidCallback? onCategoriesTap;
  final VoidCallback? onWishlistTap;
  final VoidCallback? onOrdersTap;
  final VoidCallback? onProfileTap;
  final VoidCallback? onAdminTap;
  final VoidCallback? onAboutTap;

  const PetfastDrawer({
    super.key,
    this.onHomeTap,
    this.onCategoriesTap,
    this.onWishlistTap,
    this.onOrdersTap,
    this.onProfileTap,
    this.onAdminTap,
    this.onAboutTap,
  });

  static const Color navy = Color(0xFF0A2E46);
  static const Color lime = Color(0xFF9CE83B);
  static const Color dividerColor = Color(0xFFE2E8F0);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(0)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
              child: Column(
                children: [
                  PetfastWidgets.logoTitle(fontSize: 30, color: navy),
                  const SizedBox(height: 8),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(child: Divider(color: lime, thickness: 1.5)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          'Pets & Care',
                          style: TextStyle(
                            color: navy,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(child: Divider(color: lime, thickness: 1.5)),
                    ],
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(color: dividerColor, thickness: 1),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _DrawerItem(
                    icon: Icons.home_rounded,
                    label: 'Home',
                    onTap: () => _handleTap(context, onHomeTap),
                  ),
                  _DrawerItem(
                    icon: Icons.grid_view_rounded,
                    label: 'Categories',
                    onTap: () => _handleTap(context, onCategoriesTap),
                  ),
                  _DrawerItem(
                    icon: Icons.favorite_rounded,
                    label: 'Wishlist',
                    onTap: () => _handleTap(context, onWishlistTap),
                  ),
                  _DrawerItem(
                    icon: Icons.receipt_long_rounded,
                    label: 'My Orders',
                    onTap: () => _handleTap(context, onOrdersTap),
                  ),
                  _DrawerItem(
                    icon: Icons.person_rounded,
                    label: 'Profile',
                    onTap: () => _handleTap(context, onProfileTap),
                  ),
                  if (onAdminTap != null)
                    _DrawerItem(
                      icon: Icons.space_dashboard_rounded,
                      label: 'Dashboard',
                      onTap: () => _handleTap(context, onAdminTap),
                    ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(color: dividerColor, thickness: 1),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: _DrawerItem(
                icon: Icons.info_outline_rounded,
                label: 'About Petfast',
                onTap: () => _handleTap(context, onAboutTap),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleTap(BuildContext context, VoidCallback? callback) {
    Navigator.pop(context);
    callback?.call();
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Icon(
        icon,
        color: PetfastDrawer.lime,
        size: 24,
      ),
      title: Text(
        label,
        style: const TextStyle(
          color: PetfastDrawer.navy,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      onTap: onTap,
    );
  }
}