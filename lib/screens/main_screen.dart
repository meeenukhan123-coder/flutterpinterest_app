// lib/screens/main_screen.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/app_theme.dart';
import '../utils/app_constants.dart';
import '../widgets/custom_app_bar.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'create_pin_screen.dart';
import 'inbox_screen.dart';
import 'profile_screen.dart';
import 'collage_screen.dart';
import 'board_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  late PageController _pageController;

  // ── Diagram ke according 5 tabs ──────────────────────────
  final List<String> _titles = [
    'Home',
    'Search',
    'Create',
    'Inbox',
    'Profile',
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    // Create tab (index 2) → bottom sheet open karo, page switch mat karo
    if (index == 2) {
      _showCreatePinSheet(context);
      return;
    }
    setState(() => _currentIndex = index);
    _pageController.animateToPage(
      // Create tab skip — page index adjust karo
      index > 2 ? index - 1 : index,
      duration: AppConstants.shortAnimation,
      curve: Curves.easeInOut,
    );
  }

  // ── AppBar logic ─────────────────────────────────────────
  // Profile tab → no appbar (profile has its own header)
  // Home → show Pinterest logo
  // Others → show title
  PreferredSizeWidget? _buildAppBar() {
    if (_currentIndex == 4) return null; // Profile — no appbar
    if (_currentIndex == 0) return null; // Home — no appbar
    return PinterestAppBar(
      title: _titles[_currentIndex],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
      isDark ? AppTheme.darkBackground : const Color(0xFFF8F8F8),
      appBar: _buildAppBar(),

      // ── 4 real pages (Create is a sheet, not a page) ──────
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (index) {
          // Reverse-map page index → tab index (skip Create=2)
          setState(() => _currentIndex = index >= 2 ? index + 1 : index);
        },
        children: const [
          HomeScreen(),    // tab 0 → page 0
          SearchScreen(),  // tab 1 → page 1
          InboxScreen(),   // tab 3 → page 2
          ProfileScreen(), // tab 4 → page 3
        ],
      ),

      bottomNavigationBar: _buildBottomNavBar(isDark),
    );
  }

  // ── Bottom Nav Bar ────────────────────────────────────────
  Widget _buildBottomNavBar(bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.pureWhite,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Home
              _NavItem(
                icon: Icons.home_rounded,
                outlinedIcon: Icons.home_outlined,
                label: 'Home',
                index: 0,
                currentIndex: _currentIndex,
                onTap: _onTabTapped,
              ),
              // Search
              _NavItem(
                icon: Icons.search_rounded,
                outlinedIcon: Icons.search_rounded,
                label: 'Search',
                index: 1,
                currentIndex: _currentIndex,
                onTap: _onTabTapped,
              ),
              // ── Create (plus button — center) ─────────────
              _CreateButton(onTap: () => _showCreatePinSheet(context)),
              // Inbox
              _NavItem(
                icon: Icons.notifications_rounded,
                outlinedIcon: Icons.notifications_outlined,
                label: 'Inbox',
                index: 3,
                currentIndex: _currentIndex,
                onTap: _onTabTapped,
              ),
              // Profile
              _NavItem(
                icon: Icons.person_rounded,
                outlinedIcon: Icons.person_outline_rounded,
                label: 'Profile',
                index: 4,
                currentIndex: _currentIndex,
                onTap: _onTabTapped,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Create Pin Bottom Sheet ───────────────────────────────
  void _showCreatePinSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _CreatePinSheet(),
    );
  }
}

// ── Regular Nav Item ─────────────────────────────────────────
class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData outlinedIcon;
  final String label;
  final int index;
  final int currentIndex;
  final Function(int) onTap;

  const _NavItem({
    required this.icon,
    required this.outlinedIcon,
    required this.label,
    required this.index,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = index == currentIndex;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: AppConstants.shortAnimation,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryRed.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppConstants.radiusFull),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: AppConstants.shortAnimation,
              child: Icon(
                isSelected ? icon : outlinedIcon,
                key: ValueKey(isSelected),
                color: isSelected ? AppTheme.primaryRed : AppTheme.mediumGrey,
                size: 24,
              ),
            ),
            const SizedBox(height: 2),
            AnimatedDefaultTextStyle(
              duration: AppConstants.shortAnimation,
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight:
                isSelected ? FontWeight.w700 : FontWeight.w400,
                color:
                isSelected ? AppTheme.primaryRed : AppTheme.mediumGrey,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Center Create "+" Button ──────────────────────────────────
class _CreateButton extends StatelessWidget {
  final VoidCallback onTap;
  const _CreateButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: AppTheme.primaryRed,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryRed.withOpacity(0.35),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(
          Icons.add_rounded,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}


class _CreatePinSheet extends StatelessWidget {
  const _CreatePinSheet();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 36,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Header ──────────────────────────────────────
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(
                  Icons.close_rounded,
                  color: isDark ? Colors.white : Colors.black87,
                  size: 26,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                'Start creating now',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // ── 3 Options ────────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _CreateOption(
                icon: Icons.push_pin_outlined,
                label: 'Pin',
                isDark: isDark,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CreatePinScreen()),
                  );
                },
              ),
              _CreateOption(
                icon: Icons.auto_awesome_mosaic_outlined,
                label: 'Collage',
                isDark: isDark,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CollageScreen(),
                    ),
                  );
                },
              ),
              _CreateOption(
                icon: Icons.grid_view_rounded,
                label: 'Board',
                isDark: isDark,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const BoardScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Create Option Widget ──────────────────────────────────────
class _CreateOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isDark;
  final VoidCallback onTap;

  const _CreateOption({
    required this.icon,
    required this.label,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF2E2E2E) : const Color(0xFFF0F0F0),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              icon,
              size: 36,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}