import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:teknoganik_hijau_app/core/theme.dart';
import 'package:teknoganik_hijau_app/core/constants.dart';
import 'home_screen.dart';
import 'products_screen.dart';
import 'chat_screen.dart';
import 'produk_screen.dart';
import 'contact_screen.dart';

// 5-tab layout: Utama | PowerGRO | [Chat centre] | Produk | Hubungi
// Index mapping: 0=Utama 1=PowerGRO 2=Chat 3=Produk 4=Hubungi

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    ProductsScreen(),
    ChatScreen(),
    ProdukScreen(),
    ContactScreen(),
  ];

  static const List<_NavItem> _sideTabs = [
    _NavItem(icon: Icons.home_outlined, activeIcon: Icons.home, label: 'Utama'),
    _NavItem(icon: Icons.eco_outlined, activeIcon: Icons.eco, label: 'PowerGRO'),
    // index 2 = chat (rendered separately as raised centre button)
    _NavItem(icon: Icons.storefront_outlined, activeIcon: Icons.storefront, label: 'Produk'),
    _NavItem(icon: Icons.phone_outlined, activeIcon: Icons.phone, label: 'Hubungi'),
  ];

  // Maps side-tab order → screen index (skips centre slot 2)
  static const List<int> _sideTabScreenIndex = [0, 1, 3, 4];

  Future<void> _launchWhatsApp() async {
    final Uri url = Uri.parse(kWaUrl);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not launch WhatsApp')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: ClipRect(
        child: Column(
          children: [
            // Hide global header on Chat tab (index 2) — it has its own header
            if (_selectedIndex != 2)
              _AppHeader(onWhatsApp: _launchWhatsApp),
            Expanded(
              child: IndexedStack(
                index: _selectedIndex,
                children: _screens,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.background.withOpacity(0.97),
        border: Border(top: BorderSide(color: AppTheme.border.withOpacity(0.6))),
        boxShadow: [
          BoxShadow(
            color: AppTheme.forest.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 70,
          child: Row(
            children: [
              // Left 2 tabs: Utama, PowerGRO
              ..._sideTabScreenIndex.take(2).toList().asMap().entries.map((e) {
                final sideIdx = e.key;
                final screenIdx = e.value;
                return _buildSideTab(
                    _sideTabs[sideIdx], screenIdx, sideIdx);
              }),

              // Centre chat button
              _buildCentreButton(),

              // Right 2 tabs: Ejen, Hubungi
              ..._sideTabScreenIndex.skip(2).toList().asMap().entries.map((e) {
                final sideIdx = e.key + 2;
                final screenIdx = e.value;
                return _buildSideTab(
                    _sideTabs[sideIdx], screenIdx, sideIdx);
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSideTab(_NavItem tab, int screenIdx, int sideIdx) {
    final active = _selectedIndex == screenIdx;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedIndex = screenIdx),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 44,
              height: 30,
              decoration: BoxDecoration(
                color: active
                    ? AppTheme.primary.withOpacity(0.12)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Icon(
                active ? tab.activeIcon : tab.icon,
                size: 18,
                color: active ? AppTheme.primary : AppTheme.muted,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              tab.label,
              style: GoogleFonts.poppins(
                fontSize: 9,
                fontWeight: FontWeight.w600,
                color: active ? AppTheme.primary : AppTheme.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCentreButton() {
    final isActive = _selectedIndex == 2;
    return SizedBox(
      width: 72,
      child: GestureDetector(
        onTap: () => setState(() => _selectedIndex = 2),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Raised elevated circle
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isActive
                      ? [AppTheme.forest, AppTheme.primary]
                      : [AppTheme.primary, AppTheme.leaf],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primary.withOpacity(0.45),
                    blurRadius: 14,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.smart_toy_outlined,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              'AI Chat',
              style: GoogleFonts.poppins(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                color: isActive ? AppTheme.primary : AppTheme.forest,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // FAB removed
}

class _AppHeader extends StatelessWidget {
  final VoidCallback onWhatsApp;
  const _AppHeader({required this.onWhatsApp});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 10,
        left: 20,
        right: 20,
        bottom: 14,
      ),
      decoration: BoxDecoration(
        color: AppTheme.forest,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon circle
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.eco, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          // Brand text
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Teknoganik Hijau',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.2,
                ),
              ),
              Text(
                'POWERGRO · MALAYSIA',
                style: GoogleFonts.poppins(
                  fontSize: 9,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.2,
                  color: Colors.white.withOpacity(0.55),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  const _NavItem(
      {required this.icon, required this.activeIcon, required this.label});
}
