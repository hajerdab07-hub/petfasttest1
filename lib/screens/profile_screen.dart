import 'package:flutter/material.dart';
import '../services/store_controller.dart';
import 'admin_dashboard_screen.dart';
import 'home_screen.dart';
import 'login_screen.dart';
import 'saved_orders_screen.dart';

class ProfileScreen extends StatefulWidget {
  final StoreController store;
  final String displayName;

  const ProfileScreen({
    super.key,
    required this.store,
    this.displayName = 'Pet Parent',
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const Color navy = Color(0xFF0A2E46);
  static const Color lime = Color(0xFF9CE83B);
  static const Color surfaceBg = Color(0xFFF6F7F9);

  bool _notificationsEnabled = true;
  String _selectedLanguage = 'English';

  String get _initial {
    final trimmed = widget.displayName.trim();
    if (trimmed.isEmpty) return 'P';
    return trimmed[0].toUpperCase();
  }

  void _showLanguageDialog() {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Language', style: TextStyle(color: navy)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('English'),
              trailing: _selectedLanguage == 'English'
                  ? const Icon(Icons.check, color: navy)
                  : null,
              onTap: () {
                setState(() => _selectedLanguage = 'English');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('العربية'),
              trailing: _selectedLanguage == 'العربية'
                  ? const Icon(Icons.check, color: navy)
                  : null,
              onTap: () {
                setState(() => _selectedLanguage = 'العربية');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _tileCard({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    Widget? trailing,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: navy.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: lime.withValues(alpha: 0.22),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: navy, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: navy,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
        ),
        trailing: trailing ??
            const Icon(Icons.chevron_right_rounded, color: Color(0xFF475569)),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.store,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: surfaceBg,
          appBar: AppBar(
            backgroundColor: navy,
            foregroundColor: Colors.white,
            title: const Text(
              'Profile',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                tooltip: 'Back to Store',
                icon: const Icon(Icons.storefront_outlined),
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HomeScreen(store: widget.store),
                  ),
                ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: navy.withValues(alpha: 0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: navy,
                      child: Text(
                        _initial,
                        style: const TextStyle(
                          color: lime,
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.displayName,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: navy,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.store.isAdmin
                                ? 'Store Workspace'
                                : 'petfast@account.app',
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (widget.store.isAdmin)
                _tileCard(
                  icon: Icons.space_dashboard_rounded,
                  title: 'Dashboard',
                  subtitle: 'Manage products, prices & discounts',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AdminDashboardScreen(store: widget.store),
                    ),
                  ),
                ),
              _tileCard(
                icon: Icons.receipt_long_rounded,
                title: 'My orders',
                subtitle: 'Track your purchases',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SavedOrdersScreen()),
                ),
              ),
              _tileCard(
                icon: Icons.notifications_none_rounded,
                title: 'Notifications',
                subtitle: _notificationsEnabled ? 'Enabled' : 'Muted',
                trailing: Switch(
                  value: _notificationsEnabled,
                  activeThumbColor: navy,
                  activeTrackColor: lime,
                  onChanged: (val) =>
                      setState(() => _notificationsEnabled = val),
                ),
                onTap: () => setState(
                  () => _notificationsEnabled = !_notificationsEnabled,
                ),
              ),
              _tileCard(
                icon: Icons.language_rounded,
                title: 'Language',
                subtitle: _selectedLanguage,
                onTap: _showLanguageDialog,
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: navy,
                  side: const BorderSide(color: navy, width: 1.2),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(Icons.logout_rounded),
                label: const Text(
                  'Switch Account / Sign Out',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  widget.store.signOut();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LoginScreen(store: widget.store),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}