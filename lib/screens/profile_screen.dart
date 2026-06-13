import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/app_theme.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

// ─────────────────────────────────────────────────────────────
// ProfileScreen — Pinterest-style
// UPDATES:
//   1. Light/Dark theme full support
//   2. Category chips on Pins tab: click actions with bottom sheet
//   3. Board suggestion cards: click opens board detail
//   4. Hover animations on pins, boards, collages (improved)
//   5. All buttons have working click actions
//   6. Save button on pin cards fully interactive
//   7. Filter chip visual feedback improved
// ─────────────────────────────────────────────────────────────

// ── Helper widget: safe network image with fallback ──────────
class _SafeImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final String fallbackText;
  final Color fallbackColor;
  final double fallbackFontSize;

  const _SafeImage({
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallbackText = '?',
    this.fallbackColor = const Color(0xFF2D6A4F),
    this.fallbackFontSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          width: width,
          height: height,
          color: const Color(0xFF2A2A2A),
          child: const Center(
            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white38),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: fallbackColor,
          alignment: Alignment.center,
          child: Text(
            fallbackText,
            style: GoogleFonts.inter(
              fontSize: fallbackFontSize,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────
// ProfileScreen
// ─────────────────────────────────────────────────────────────
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchCtrl = TextEditingController();
  String _activeFilter = 'all';

  static const String _dpUrl =
      'https://images.unsplash.com/photo-1604263439201-171fb8c0fddc?w=400';

  static const List<Map<String, dynamic>> _boardSuggestions = [
    {
      'title': 'Hand embroidery ...',
      'pins': 63,
      'images': [
        'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=300',
        'https://images.unsplash.com/photo-1529778873920-4da4926a72c2?w=300',
      ],
    },
    {
      'title': 'Wedding cards',
      'pins': 23,
      'images': [
        'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?w=300',
        'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=300',
      ],
    },
    {
      'title': 'Fashion',
      'pins': 12,
      'images': [
        'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=300',
        'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=300',
      ],
    },
    {
      'title': 'Aesthetic',
      'pins': 45,
      'images': [
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300',
        'https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?w=300',
      ],
    },
  ];

  static const List<String> _savedPins = [
    'https://images.unsplash.com/photo-1486365227551-f3f90034a57c?w=400',
    'https://images.unsplash.com/photo-1480044965905-02098d419e96?w=400',
    'https://images.unsplash.com/photo-1582794543139-8ac9cb0f7b11?w=400',
    'https://images.unsplash.com/photo-1615280825886-fa817c0a06cc?w=400',
    'https://images.unsplash.com/photo-1732127747097-ada03b0a8a20?w=400',
    'https://images.unsplash.com/photo-1672072958276-1ea7ba801720?w=400',
    'https://images.unsplash.com/photo-1710036199719-e380ebf1feb0?w=400',
    'https://images.unsplash.com/photo-1535957998253-26ae1ef29506?w=400',
    'https://images.unsplash.com/photo-1590213363762-49b45897b5a7?w=400',
    'https://images.unsplash.com/photo-1523203658085-27859efeaa41?w=400',
    'https://images.unsplash.com/photo-1591621211041-a3d8b1a4e43a?w=400',
    'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
  ];

  static const List<Map<String, dynamic>> _boards = [
    {'title': 'Hand embroidery', 'pins': 63, 'secret': false, 'cover': 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=300'},
    {'title': 'Wedding cards', 'pins': 23, 'secret': false, 'cover': 'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?w=300'},
    {'title': 'Fashion Inspo', 'pins': 12, 'secret': true, 'cover': 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=300'},
    {'title': 'Aesthetic Vibes', 'pins': 45, 'secret': false, 'cover': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300'},
    {'title': 'Nature & Travel', 'pins': 38, 'secret': false, 'cover': 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=300'},
    {'title': 'Home Decor', 'pins': 19, 'secret': true, 'cover': 'https://images.unsplash.com/photo-1590213363762-49b45897b5a7?w=300'},
  ];

  static const List<Map<String, String>> _followersList = [
    {'name': 'Ayesha Khan', 'username': '@ayeshak', 'avatar': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100'},
    {'name': 'Zara Malik', 'username': '@zaramalik', 'avatar': 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=100'},
    {'name': 'Fatima Ali', 'username': '@fatimaali', 'avatar': 'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?w=100'},
    {'name': 'Hina Baig', 'username': '@hinabaig', 'avatar': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100'},
    {'name': 'Maryam Shah', 'username': '@maryamshah', 'avatar': 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=100'},
  ];

  static const List<Map<String, String>> _followingList = [
    {'name': 'Aesthetic Vibes', 'username': '@aestheticvibes', 'avatar': 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=100'},
    {'name': 'Art & Soul', 'username': '@artandsoul', 'avatar': 'https://images.unsplash.com/photo-1518791841217-8f162f1912da?w=100'},
    {'name': 'Dreamy Decor', 'username': '@dreamydecor', 'avatar': 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=100'},
  ];

  static const List<Map<String, dynamic>> _collages = [
    {
      'title': 'Summer Mood',
      'images': [
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
        'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=400',
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400',
        'https://images.unsplash.com/photo-1480044965905-02098d419e96?w=400',
      ],
      'date': 'June 2024',
    },
    {
      'title': 'Aesthetic Dreams',
      'images': [
        'https://images.unsplash.com/photo-1486365227551-f3f90034a57c?w=400',
        'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
        'https://images.unsplash.com/photo-1582794543139-8ac9cb0f7b11?w=400',
        'https://images.unsplash.com/photo-1590213363762-49b45897b5a7?w=400',
      ],
      'date': 'May 2024',
    },
    {
      'title': 'Nature Vibes',
      'images': [
        'https://images.unsplash.com/photo-1523203658085-27859efeaa41?w=400',
        'https://images.unsplash.com/photo-1535957998253-26ae1ef29506?w=400',
        'https://images.unsplash.com/photo-1615280825886-fa817c0a06cc?w=400',
        'https://images.unsplash.com/photo-1591621211041-a3d8b1a4e43a?w=400',
      ],
      'date': 'April 2024',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _showFollowers(BuildContext context) =>
      _showUserListSheet(context, title: 'Followers', users: _followersList, isFollowing: false);

  void _showFollowing(BuildContext context) =>
      _showUserListSheet(context, title: 'Following', users: _followingList, isFollowing: true);

  void _showUserListSheet(BuildContext context,
      {required String title,
        required List<Map<String, String>> users,
        required bool isFollowing}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;
    final dividerColor = isDark ? Colors.white12 : Colors.black12;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.4,
        maxChildSize: 0.92,
        builder: (_, scrollCtrl) => Container(
          decoration: BoxDecoration(
            color: sheetBg,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(children: [
            Container(
                width: 40, height: 4,
                margin: const EdgeInsets.only(top: 12, bottom: 4),
                decoration: BoxDecoration(color: isDark ? Colors.white24 : Colors.black12, borderRadius: BorderRadius.circular(2))),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(children: [
                GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.close_rounded, size: 22, color: textColor)),
                const SizedBox(width: 16),
                Text(title, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: textColor)),
                const SizedBox(width: 8),
                Text('(${users.length})',
                    style: GoogleFonts.inter(fontSize: 15, color: isDark ? Colors.white.withOpacity(0.45) : Colors.black45, fontWeight: FontWeight.w500)),
              ]),
            ),
            Divider(height: 1, color: dividerColor),
            Expanded(
              child: ListView.separated(
                controller: scrollCtrl,
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: users.length,
                separatorBuilder: (_, __) => Divider(height: 1, indent: 72, color: dividerColor),
                itemBuilder: (_, i) {
                  final user = users[i];
                  final avatarInitial = user['name']!.isNotEmpty ? user['name']![0].toUpperCase() : '?';
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    leading: CircleAvatar(
                      radius: 24,
                      backgroundColor: const Color(0xFF2D6A4F),
                      child: ClipOval(
                        child: _SafeImage(url: user['avatar']!, width: 48, height: 48, fallbackText: avatarInitial, fallbackColor: const Color(0xFF2D6A4F), fallbackFontSize: 18),
                      ),
                    ),
                    title: Text(user['name']!, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: textColor)),
                    subtitle: Text(user['username']!, style: GoogleFonts.inter(fontSize: 12, color: isDark ? Colors.white.withOpacity(0.45) : Colors.black45)),
                    trailing: isFollowing
                        ? _FollowToggleButton()
                        : GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        _showSnack(context, 'Removed ${user['name']}');
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF333333) : const Color(0xFFF0F0F0),
                            borderRadius: BorderRadius.circular(100)),
                        child: Text('Remove',
                            style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: textColor)),
                      ),
                    ),
                  );
                },
              ),
            ),
          ]),
        ),
      ),
    );
  }

  void _showSnack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: GoogleFonts.inter()),
      backgroundColor: Colors.black87,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF111111) : Colors.white;
    final tabBg = isDark ? const Color(0xFF111111) : Colors.white;
    final labelColor = isDark ? Colors.white : Colors.black87;
    final unselectedColor = isDark ? Colors.white54 : Colors.black45;
    final indicatorColor = isDark ? Colors.white : Colors.black87;

    return Scaffold(
      backgroundColor: bg,
      body: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          SliverToBoxAdapter(child: _buildTopBar(context, isDark)),
        ],
        body: Column(
          children: [
            Container(
              color: tabBg,
              child: TabBar(
                controller: _tabController,
                labelStyle: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700),
                unselectedLabelStyle: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w400),
                labelColor: labelColor,
                unselectedLabelColor: unselectedColor,
                indicatorColor: indicatorColor,
                indicatorWeight: 2.5,
                tabs: const [
                  Tab(text: 'Pins'),
                  Tab(text: 'Boards'),
                  Tab(text: 'Collages'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _PinsTab(
                    searchCtrl: _searchCtrl,
                    activeFilter: _activeFilter,
                    onFilterChange: (f) => setState(() => _activeFilter = f),
                    boardSuggestions: _boardSuggestions,
                    savedPins: _savedPins,
                    isDark: isDark,
                  ),
                  _BoardsTab(boards: _boards, isDark: isDark),
                  _CollagesTab(isDark: isDark, collages: _collages),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, bool isDark) {
    final bg = isDark ? const Color(0xFF111111) : Colors.white;
    final iconColor = isDark ? Colors.white : Colors.black87;

    return Container(
      color: bg,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        left: 12,
        right: 12,
        bottom: 4,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _showProfileSheet(context),
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: isDark ? Colors.white24 : Colors.black12, width: 1.5),
              ),
              clipBehavior: Clip.antiAlias,
              child: _SafeImage(url: _dpUrl, width: 36, height: 36, fallbackText: 'S', fallbackColor: const Color(0xFFE60023), fallbackFontSize: 16),
            ),
          ),
          const Spacer(),
          // Share button
          IconButton(
            icon: Icon(Icons.ios_share_rounded, color: iconColor, size: 22),
            onPressed: () => _showSnack(context, 'Sharing profile...'),
          ),
          IconButton(
            icon: Icon(Icons.settings_outlined, color: iconColor, size: 24),
            onPressed: () => _openSettings(context),
          ),
        ],
      ),
    );
  }

  void _openSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const _SettingsSheet(),
    );
  }

  void _showProfileSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.55,
        minChildSize: 0.3,
        maxChildSize: 0.9,
        builder: (_, scrollCtrl) => Container(
          decoration: BoxDecoration(
            color: sheetBg,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: ListView(
            controller: scrollCtrl,
            padding: const EdgeInsets.all(24),
            children: [
              Center(
                child: Container(
                    width: 40, height: 4,
                    decoration: BoxDecoration(color: isDark ? Colors.white24 : Colors.black12, borderRadius: BorderRadius.circular(2))),
              ),
              const SizedBox(height: 20),
              Center(
                child: ClipOval(
                  child: _SafeImage(url: _dpUrl, width: 80, height: 80, fallbackText: 'S', fallbackColor: const Color(0xFFE60023), fallbackFontSize: 30),
                ),
              ),
              const SizedBox(height: 12),
              Center(child: Text('Sara Ahmed', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w800, color: textColor))),
              Center(child: Text('@saraaesthetics', style: GoogleFonts.inter(fontSize: 13, color: isDark ? Colors.white.withOpacity(0.45) : Colors.black45))),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                      onTap: () { Navigator.pop(context); _showFollowers(context); },
                      child: _StatItem(count: '5', label: 'Followers', isDark: isDark)),
                  Container(width: 1, height: 28, color: isDark ? Colors.white12 : Colors.black12, margin: const EdgeInsets.symmetric(horizontal: 24)),
                  GestureDetector(
                      onTap: () { Navigator.pop(context); _showFollowing(context); },
                      child: _StatItem(count: '3', label: 'Following', isDark: isDark)),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () { Navigator.pop(context); _openEditProfile(context); },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: isDark ? Colors.white24 : Colors.black12, width: 1.5),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text('Edit profile', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: textColor)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openEditProfile(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const _EditProfileScreen()));
  }
}

// ─────────────────────────────────────────────────────────────
// Pins Tab — UPDATED with category actions
// ─────────────────────────────────────────────────────────────
class _PinsTab extends StatelessWidget {
  final TextEditingController searchCtrl;
  final String activeFilter;
  final ValueChanged<String> onFilterChange;
  final List<Map<String, dynamic>> boardSuggestions;
  final List<String> savedPins;
  final bool isDark;

  const _PinsTab({
    required this.searchCtrl,
    required this.activeFilter,
    required this.onFilterChange,
    required this.boardSuggestions,
    required this.savedPins,
    required this.isDark,
  });

  Color get _bg => isDark ? const Color(0xFF111111) : Colors.white;
  Color get _searchBg => isDark ? const Color(0xFF2A2A2A) : const Color(0xFFF0F0F0);
  Color get _textColor => isDark ? Colors.white : Colors.black87;
  Color get _hintColor => isDark ? Colors.white38 : Colors.black38;
  Color get _chipActive => isDark ? const Color(0xFF3A3A3A) : const Color(0xFFE8E8E8);
  Color get _chipInactive => isDark ? const Color(0xFF2A2A2A) : const Color(0xFFF5F5F5);
  Color get _chipActiveBorder => isDark ? Colors.white24 : Colors.black26;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(color: _searchBg, borderRadius: BorderRadius.circular(100)),
                    child: TextField(
                      controller: searchCtrl,
                      style: GoogleFonts.inter(fontSize: 14, color: _textColor),
                      decoration: InputDecoration(
                        hintText: 'Search your Pins',
                        hintStyle: GoogleFonts.inter(color: _hintColor, fontSize: 14),
                        prefixIcon: Icon(Icons.search_rounded, color: _hintColor, size: 20),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () => _showAddPinSheet(context),
                  child: Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(color: _searchBg, borderRadius: BorderRadius.circular(100)),
                    child: Icon(Icons.add_rounded, color: _textColor, size: 24),
                  ),
                ),
              ],
            ),
          ),
        ),

        // ── Filter chips with actions ──
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(
                    isActive: activeFilter == 'all',
                    isDark: isDark,
                    onTap: () {
                      onFilterChange('all');
                      _showFilterAction(context, 'All Pins', 'Showing all your saved pins');
                    },
                    activeColor: _chipActive,
                    inactiveColor: _chipInactive,
                    activeBorder: _chipActiveBorder,
                    child: Icon(Icons.grid_view_rounded, color: _textColor, size: 18),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    isActive: activeFilter == 'favourites',
                    isDark: isDark,
                    onTap: () {
                      onFilterChange('favourites');
                      _showFilterAction(context, 'Favourites', 'Showing your favourite pins ⭐');
                    },
                    activeColor: _chipActive,
                    inactiveColor: _chipInactive,
                    activeBorder: _chipActiveBorder,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.star_rounded, color: _textColor, size: 16),
                        const SizedBox(width: 4),
                        Text('Favourites', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textColor)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    isActive: activeFilter == 'created',
                    isDark: isDark,
                    onTap: () {
                      onFilterChange('created');
                      _showFilterAction(context, 'Created by you', 'Showing pins you created 🎨');
                    },
                    activeColor: _chipActive,
                    inactiveColor: _chipInactive,
                    activeBorder: _chipActiveBorder,
                    child: Text('Created by you', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textColor)),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    isActive: activeFilter == 'recent',
                    isDark: isDark,
                    onTap: () {
                      onFilterChange('recent');
                      _showFilterAction(context, 'Recently saved', 'Showing recently saved pins 🕐');
                    },
                    activeColor: _chipActive,
                    inactiveColor: _chipInactive,
                    activeBorder: _chipActiveBorder,
                    child: Text('Recent', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _textColor)),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Board suggestions header
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(left: 12, bottom: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Board suggestions',
                    style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: _textColor)),
                GestureDetector(
                  onTap: () => _showAllBoardSuggestions(context),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Text('See all', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.primaryRed)),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Board suggestions list
        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: boardSuggestions.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (_, i) => _BoardSuggestionCard(
                board: boardSuggestions[i],
                isDark: isDark,
                onTap: () => _showBoardSuggestionAction(context, boardSuggestions[i]),
              ),
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 20)),

        // Saved Pins header
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Your saved Pins', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: _textColor)),
                GestureDetector(
                  onTap: () => _showSortOptions(context),
                  child: Icon(Icons.tune_rounded, color: _textColor, size: 22),
                ),
              ],
            ),
          ),
        ),

        // Masonry grid
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          sliver: _MasonryPinsGrid(pins: savedPins, isDark: isDark),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }

  void _showFilterAction(BuildContext context, String title, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: GoogleFonts.inter()),
      backgroundColor: Colors.black87,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      duration: const Duration(seconds: 1),
    ));
  }

  void _showAddPinSheet(BuildContext context) {
    final isDarkLocal = isDark;
    final sheetBg = isDarkLocal ? const Color(0xFF1A1A1A) : Colors.white;
    final textCol = isDarkLocal ? Colors.white : Colors.black87;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: BoxDecoration(color: sheetBg, borderRadius: const BorderRadius.vertical(top: Radius.circular(24))),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: isDarkLocal ? Colors.white24 : Colors.black12, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 20),
            Text('Create new', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: textCol)),
            const SizedBox(height: 20),
            _AddOptionTile(icon: Icons.push_pin_rounded, label: 'Create Pin', subtitle: 'Save a photo or video', isDark: isDarkLocal, onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening pin creator...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }),
            const SizedBox(height: 8),
            _AddOptionTile(icon: Icons.dashboard_outlined, label: 'Create Board', subtitle: 'Organise your ideas', isDark: isDarkLocal, onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening board creator...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }),
            const SizedBox(height: 8),
            _AddOptionTile(icon: Icons.auto_awesome_mosaic_outlined, label: 'Create Collage', subtitle: 'Mix pins into a collage', isDark: isDarkLocal, onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening collage creator...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _showBoardSuggestionAction(BuildContext context, Map<String, dynamic> board) {
    final isDarkLocal = isDark;
    final sheetBg = isDarkLocal ? const Color(0xFF1A1A1A) : Colors.white;
    final textCol = isDarkLocal ? Colors.white : Colors.black87;
    final images = board['images'] as List<String>;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: BoxDecoration(color: sheetBg, borderRadius: const BorderRadius.vertical(top: Radius.circular(24))),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: isDarkLocal ? Colors.white24 : Colors.black12, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                height: 100, width: double.infinity,
                child: Row(children: [
                  Expanded(flex: 2, child: _SafeImage(url: images[0], height: 100, fallbackText: '', fallbackColor: const Color(0xFF2A2A2A))),
                  const SizedBox(width: 2),
                  Expanded(child: _SafeImage(url: images.length > 1 ? images[1] : images[0], height: 100, fallbackText: '', fallbackColor: const Color(0xFF333333))),
                ]),
              ),
            ),
            const SizedBox(height: 16),
            Text(board['title'] as String, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: textCol)),
            Text('${board['pins']} Pins', style: GoogleFonts.inter(fontSize: 13, color: isDarkLocal ? Colors.white54 : Colors.black45)),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Following ${board['title']}!', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: isDarkLocal ? Colors.white24 : Colors.black26),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text('Follow', style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: textCol)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Board "${board['title']}" created! 🎉', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryRed,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text('Create board', style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: Colors.white)),
                ),
              ),
            ]),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _showAllBoardSuggestions(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Loading more board suggestions...', style: GoogleFonts.inter()),
      backgroundColor: Colors.black87,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ));
  }

  void _showSortOptions(BuildContext context) {
    final isDarkLocal = isDark;
    final sheetBg = isDarkLocal ? const Color(0xFF1A1A1A) : Colors.white;
    final textCol = isDarkLocal ? Colors.white : Colors.black87;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: BoxDecoration(color: sheetBg, borderRadius: const BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, margin: const EdgeInsets.only(top: 12, bottom: 16), decoration: BoxDecoration(color: isDarkLocal ? Colors.white24 : Colors.black12, borderRadius: BorderRadius.circular(2))),
            Text('Sort & Filter', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: textCol)),
            const SizedBox(height: 8),
            ...['Newest first', 'Oldest first', 'A-Z', 'By board'].map((opt) => ListTile(
              title: Text(opt, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: textCol)),
              leading: Icon(Icons.sort_rounded, color: isDarkLocal ? Colors.white54 : Colors.black54),
              onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Sorting: $opt', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); },
            )),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Add Option Tile helper
// ─────────────────────────────────────────────────────────────
class _AddOptionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final bool isDark;
  final VoidCallback onTap;

  const _AddOptionTile({required this.icon, required this.label, required this.subtitle, required this.isDark, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF2A2A2A) : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(color: AppTheme.primaryRed.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: AppTheme.primaryRed, size: 22),
          ),
          const SizedBox(width: 14),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: isDark ? Colors.white : Colors.black87)),
            Text(subtitle, style: GoogleFonts.inter(fontSize: 12, color: isDark ? Colors.white54 : Colors.black45)),
          ]),
          const Spacer(),
          Icon(Icons.chevron_right_rounded, color: isDark ? Colors.white30 : Colors.black38),
        ]),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Filter Chip — UPDATED light/dark support
// ─────────────────────────────────────────────────────────────
class _FilterChip extends StatelessWidget {
  final bool isActive;
  final bool isDark;
  final VoidCallback onTap;
  final Widget child;
  final Color activeColor;
  final Color inactiveColor;
  final Color activeBorder;

  const _FilterChip({
    required this.isActive,
    required this.isDark,
    required this.onTap,
    required this.child,
    required this.activeColor,
    required this.inactiveColor,
    required this.activeBorder,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? activeColor : inactiveColor,
          borderRadius: BorderRadius.circular(100),
          border: isActive ? Border.all(color: activeBorder, width: 1.5) : null,
          boxShadow: isActive
              ? [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2))]
              : null,
        ),
        child: child,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Board Suggestion Card — UPDATED with onTap + light theme
// ─────────────────────────────────────────────────────────────
class _BoardSuggestionCard extends StatefulWidget {
  final Map<String, dynamic> board;
  final bool isDark;
  final VoidCallback onTap;

  const _BoardSuggestionCard({required this.board, required this.isDark, required this.onTap});

  @override
  State<_BoardSuggestionCard> createState() => _BoardSuggestionCardState();
}

class _BoardSuggestionCardState extends State<_BoardSuggestionCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 150));
    _scale = Tween<double>(begin: 1.0, end: 0.96).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final images = widget.board['images'] as List<String>;
    final textColor = widget.isDark ? Colors.white : Colors.black87;
    final subColor = widget.isDark ? Colors.white54 : Colors.black45;

    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) => Transform.scale(scale: _scale.value, child: child),
        child: SizedBox(
          width: 180,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    SizedBox(
                      height: 150, width: 180,
                      child: Row(children: [
                        Expanded(flex: 2, child: _SafeImage(url: images[0], height: 150, fallbackText: '', fallbackColor: const Color(0xFF2A2A2A))),
                        const SizedBox(width: 2),
                        Expanded(child: _SafeImage(url: images.length > 1 ? images[1] : images[0], height: 150, fallbackText: '', fallbackColor: const Color(0xFF333333))),
                      ]),
                    ),
                    Positioned(
                      bottom: 10, left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.65),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text('Create', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(widget.board['title'] as String, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: textColor), overflow: TextOverflow.ellipsis),
              Text('${widget.board['pins']} Pins', style: GoogleFonts.inter(fontSize: 12, color: subColor)),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Masonry Pins Grid — UPDATED with isDark
// ─────────────────────────────────────────────────────────────
class _MasonryPinsGrid extends StatelessWidget {
  final List<String> pins;
  final bool isDark;

  const _MasonryPinsGrid({required this.pins, required this.isDark});

  double _heightForIndex(int index) {
    const heights = [220.0, 160.0, 190.0, 240.0, 170.0, 210.0];
    return heights[index % heights.length];
  }

  @override
  Widget build(BuildContext context) {
    final leftPins = <MapEntry<int, String>>[];
    final rightPins = <MapEntry<int, String>>[];
    for (int i = 0; i < pins.length; i++) {
      if (i.isEven) leftPins.add(MapEntry(i, pins[i]));
      else rightPins.add(MapEntry(i, pins[i]));
    }
    return SliverToBoxAdapter(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _MasonryColumn(items: leftPins, heightFor: _heightForIndex)),
          const SizedBox(width: 6),
          Expanded(child: _MasonryColumn(items: rightPins, heightFor: _heightForIndex)),
        ],
      ),
    );
  }
}

class _MasonryColumn extends StatelessWidget {
  final List<MapEntry<int, String>> items;
  final double Function(int) heightFor;

  const _MasonryColumn({required this.items, required this.heightFor});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items.map((e) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: _PinCard(url: e.value, height: heightFor(e.key), heroTag: 'pin_${e.key}'),
      )).toList(),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Pin Card — UPDATED: improved hover + save toggle
// ─────────────────────────────────────────────────────────────
class _PinCard extends StatefulWidget {
  final String url;
  final double height;
  final String heroTag;

  const _PinCard({required this.url, required this.height, required this.heroTag});

  @override
  State<_PinCard> createState() => _PinCardState();
}

class _PinCardState extends State<_PinCard> with SingleTickerProviderStateMixin {
  bool _isSaved = false;
  bool _hovering = false;
  late final AnimationController _hoverCtrl;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _hoverCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 200));
    _scaleAnim = Tween<double>(begin: 1.0, end: 1.06).animate(
      CurvedAnimation(parent: _hoverCtrl, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() { _hoverCtrl.dispose(); super.dispose(); }

  void _openFullScreen(BuildContext context) {
    Navigator.of(context).push(PageRouteBuilder(
      opaque: false,
      barrierDismissible: true,
      barrierColor: Colors.black87,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (_, animation, __) => FadeTransition(
        opacity: animation,
        child: _FullScreenPinViewer(imageUrl: widget.url, heroTag: widget.heroTag),
      ),
    ));
  }

  void _showMoreOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1A1A1A),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, margin: const EdgeInsets.only(top: 12, bottom: 8), decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2))),
            ListTile(
              leading: const Icon(Icons.share_rounded, color: Colors.white),
              title: Text('Share', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w500)),
              onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Sharing pin...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); },
            ),
            ListTile(
              leading: const Icon(Icons.download_rounded, color: Colors.white),
              title: Text('Download', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w500)),
              onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Downloading...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); },
            ),
            ListTile(
              leading: const Icon(Icons.auto_awesome_mosaic_outlined, color: Colors.white),
              title: Text('Add to collage', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w500)),
              onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added to collage!', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); },
            ),
            ListTile(
              leading: const Icon(Icons.report_outlined, color: Colors.redAccent),
              title: Text('Report pin', style: GoogleFonts.inter(color: Colors.redAccent, fontWeight: FontWeight.w500)),
              onTap: () { Navigator.pop(context); },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) { setState(() => _hovering = true); _hoverCtrl.forward(); },
      onExit: (_) { setState(() => _hovering = false); _hoverCtrl.reverse(); },
      child: GestureDetector(
        onTap: () => _openFullScreen(context),
        onLongPress: () => setState(() {
          _isSaved = !_isSaved;
          _hovering = true;
        }),
        child: AnimatedBuilder(
          animation: _scaleAnim,
          builder: (_, child) => Transform.scale(scale: _scaleAnim.value, child: child),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Stack(
              children: [
                Hero(
                  tag: widget.heroTag,
                  child: _SafeImage(
                    url: widget.url,
                    width: double.infinity,
                    height: widget.height,
                    fallbackText: '📌',
                    fallbackColor: const Color(0xFF2A2A2A),
                    fallbackFontSize: 28,
                  ),
                ),
                // Hover overlay gradient
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: _hovering ? 1.0 : 0.0,
                  child: Container(
                    height: widget.height,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withOpacity(0.5)],
                      ),
                    ),
                  ),
                ),
                // Duration badge for taller pins
                if (widget.height > 200)
                  Positioned(
                    top: 8, left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(6)),
                      child: Text('0:23', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                    ),
                  ),
                // Save button — tap to toggle
                Positioned(
                  top: 8, right: 8,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: (_hovering || _isSaved) ? 1.0 : 0.0,
                    child: GestureDetector(
                      onTap: () {
                        setState(() => _isSaved = !_isSaved);
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(_isSaved ? 'Saved! ❤️' : 'Removed from saved', style: GoogleFonts.inter()),
                          backgroundColor: Colors.black87,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          duration: const Duration(seconds: 1),
                        ));
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          color: _isSaved ? Colors.black87 : AppTheme.primaryRed,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          _isSaved ? 'Saved' : 'Save',
                          style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
                // More options button
                Positioned(
                  bottom: 8, right: 8,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: _hovering ? 1.0 : 0.0,
                    child: GestureDetector(
                      onTap: () => _showMoreOptions(context),
                      child: Container(
                        width: 30, height: 30,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.more_horiz_rounded, color: Colors.white, size: 18),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Full Screen Pin Viewer
// ─────────────────────────────────────────────────────────────
class _FullScreenPinViewer extends StatefulWidget {
  final String imageUrl;
  final String heroTag;

  const _FullScreenPinViewer({required this.imageUrl, required this.heroTag});

  @override
  State<_FullScreenPinViewer> createState() => _FullScreenPinViewerState();
}

class _FullScreenPinViewerState extends State<_FullScreenPinViewer>
    with SingleTickerProviderStateMixin {
  final TransformationController _transformCtrl = TransformationController();
  late final AnimationController _animCtrl;
  Animation<Matrix4>? _resetAnimation;
  bool _isSaved = false;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 300))
      ..addListener(() {
        if (_resetAnimation != null) _transformCtrl.value = _resetAnimation!.value;
      });
  }

  @override
  void dispose() { _transformCtrl.dispose(); _animCtrl.dispose(); super.dispose(); }

  void _resetZoom() {
    _resetAnimation = Matrix4Tween(
      begin: _transformCtrl.value,
      end: Matrix4.identity(),
    ).animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut));
    _animCtrl.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Colors.white, size: 28),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_rounded, color: Colors.white, size: 24),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Sharing...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
          ),
          IconButton(
            icon: const Icon(Icons.more_horiz_rounded, color: Colors.white, size: 26),
            onPressed: () => _showPinOptions(context),
          ),
        ],
      ),
      body: Stack(
        children: [
          Center(
            child: Hero(
              tag: widget.heroTag,
              child: InteractiveViewer(
                transformationController: _transformCtrl,
                minScale: 0.8,
                maxScale: 5.0,
                clipBehavior: Clip.none,
                onInteractionEnd: (details) {
                  if (_transformCtrl.value.getMaxScaleOnAxis() < 1.0) _resetZoom();
                },
                child: Image.network(
                  widget.imageUrl,
                  fit: BoxFit.contain,
                  loadingBuilder: (_, child, progress) {
                    if (progress == null) return child;
                    return SizedBox(
                      width: 200, height: 200,
                      child: Center(child: CircularProgressIndicator(
                        value: progress.expectedTotalBytes != null ? progress.cumulativeBytesLoaded / progress.expectedTotalBytes! : null,
                        color: Colors.white, strokeWidth: 2,
                      )),
                    );
                  },
                  errorBuilder: (_, __, ___) => Container(
                    width: 200, height: 200,
                    color: const Color(0xFF1A1A1A),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      const Icon(Icons.broken_image_outlined, color: Colors.white54, size: 48),
                      const SizedBox(height: 8),
                      Text('Image not available', style: GoogleFonts.inter(color: Colors.white38, fontSize: 13)),
                    ]),
                  ),
                ),
              ),
            ),
          ),
          // Bottom action bar
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: EdgeInsets.only(left: 16, right: 16, top: 16, bottom: MediaQuery.of(context).padding.bottom + 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter, end: Alignment.topCenter,
                  colors: [Colors.black.withOpacity(0.85), Colors.transparent],
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _showBoardPicker(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: Colors.white30, width: 1),
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          const Icon(Icons.dashboard_outlined, color: Colors.white, size: 16),
                          const SizedBox(width: 6),
                          Text('Choose board', style: GoogleFonts.inter(fontSize: 13, color: Colors.white, fontWeight: FontWeight.w500)),
                          const SizedBox(width: 4),
                          const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.white60, size: 18),
                        ]),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      setState(() => _isSaved = !_isSaved);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(_isSaved ? 'Pin saved! ❤️' : 'Removed from saved', style: GoogleFonts.inter()),
                        backgroundColor: Colors.black87,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        duration: const Duration(seconds: 1),
                      ));
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                      decoration: BoxDecoration(
                        color: _isSaved ? Colors.black87 : AppTheme.primaryRed,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(_isSaved ? 'Saved' : 'Save', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showBoardPicker(BuildContext context) {
    final boards = ['Hand embroidery', 'Wedding cards', 'Fashion Inspo', 'Aesthetic Vibes', 'Nature & Travel', 'Home Decor'];
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(color: Color(0xFF1A1A1A), borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, margin: const EdgeInsets.only(top: 12, bottom: 16), decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2))),
            Text('Save to board', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
            const SizedBox(height: 12),
            ...boards.map((b) => ListTile(
              leading: ClipRRect(borderRadius: BorderRadius.circular(8), child: Container(width: 40, height: 40, color: const Color(0xFF2A2A2A), child: const Icon(Icons.dashboard_outlined, color: Colors.white54, size: 20))),
              title: Text(b, style: GoogleFonts.inter(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
              onTap: () {
                Navigator.pop(context);
                setState(() => _isSaved = true);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Saved to $b ✓', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))));
              },
            )),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _showPinOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(color: Color(0xFF1A1A1A), borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, margin: const EdgeInsets.only(top: 12, bottom: 8), decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2))),
            ListTile(leading: const Icon(Icons.share_rounded, color: Colors.white), title: Text('Share', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w500)), onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Sharing pin...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }),
            ListTile(leading: const Icon(Icons.download_rounded, color: Colors.white), title: Text('Download image', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w500)), onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Downloading...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }),
            ListTile(leading: const Icon(Icons.auto_awesome_mosaic_outlined, color: Colors.white), title: Text('Add to collage', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w500)), onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added to collage!', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }),
            ListTile(leading: const Icon(Icons.report_outlined, color: Colors.redAccent), title: Text('Report pin', style: GoogleFonts.inter(color: Colors.redAccent, fontWeight: FontWeight.w500)), onTap: () { Navigator.pop(context); }),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Boards Tab — UPDATED light/dark
// ─────────────────────────────────────────────────────────────
class _BoardsTab extends StatelessWidget {
  final List<Map<String, dynamic>> boards;
  final bool isDark;

  const _BoardsTab({required this.boards, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final searchBg = isDark ? const Color(0xFF2A2A2A) : const Color(0xFFF0F0F0);
    final textColor = isDark ? Colors.white : Colors.black87;
    final hintColor = isDark ? Colors.white38 : Colors.black38;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
            child: Container(
              height: 44,
              decoration: BoxDecoration(color: searchBg, borderRadius: BorderRadius.circular(100)),
              child: TextField(
                style: GoogleFonts.inter(fontSize: 14, color: textColor),
                decoration: InputDecoration(
                  hintText: 'Search your Boards',
                  hintStyle: GoogleFonts.inter(color: hintColor, fontSize: 14),
                  prefixIcon: Icon(Icons.search_rounded, color: hintColor, size: 20),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1.1,
            ),
            delegate: SliverChildBuilderDelegate(
                  (_, i) {
                if (i == 0) return _CreateBoardCard(isDark: isDark);
                final board = boards[i - 1];
                return _BoardCard(board: board);
              },
              childCount: boards.length + 1,
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }
}

class _CreateBoardCard extends StatefulWidget {
  final bool isDark;
  const _CreateBoardCard({required this.isDark});

  @override
  State<_CreateBoardCard> createState() => _CreateBoardCardState();
}

class _CreateBoardCardState extends State<_CreateBoardCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 150));
    _scale = Tween<double>(begin: 1.0, end: 0.95).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _createBoard(BuildContext context) {
    final isDark = widget.isDark;
    final sheetBg = isDark ? const Color(0xFF1A1A1A) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;
    final ctrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          decoration: BoxDecoration(color: sheetBg, borderRadius: const BorderRadius.vertical(top: Radius.circular(24))),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: isDark ? Colors.white24 : Colors.black12, borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 20),
              Text('Create board', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: textColor)),
              const SizedBox(height: 16),
              TextField(
                controller: ctrl,
                autofocus: true,
                style: GoogleFonts.inter(fontSize: 15, color: textColor),
                decoration: InputDecoration(
                  hintText: 'Board name',
                  hintStyle: GoogleFonts.inter(color: isDark ? Colors.white38 : Colors.black38),
                  filled: true,
                  fillColor: isDark ? const Color(0xFF2A2A2A) : const Color(0xFFF5F5F5),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)), padding: const EdgeInsets.symmetric(vertical: 14)),
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Board "${ctrl.text.isNotEmpty ? ctrl.text : 'New Board'}" created! 🎉', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))));
                  },
                  child: Text('Create', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textColor = widget.isDark ? Colors.white : Colors.black87;
    final borderColor = widget.isDark ? Colors.white24 : Colors.black26;
    final iconBg = widget.isDark ? const Color(0xFF2A2A2A) : const Color(0xFFF0F0F0);

    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); _createBoard(context); },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) => Transform.scale(scale: _scale.value, child: child),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: borderColor, width: 1.5),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
                child: Icon(Icons.add_rounded, color: textColor, size: 24),
              ),
              const SizedBox(height: 8),
              Text('Create board', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: textColor)),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Board Card — UPDATED: opens board detail screen
// ─────────────────────────────────────────────────────────────
class _BoardCard extends StatefulWidget {
  final Map<String, dynamic> board;

  const _BoardCard({required this.board});

  @override
  State<_BoardCard> createState() => _BoardCardState();
}

class _BoardCardState extends State<_BoardCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _hoverCtrl;
  late final Animation<double> _scaleAnim;
  bool _hovering = false;

  @override
  void initState() {
    super.initState();
    _hoverCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 200));
    _scaleAnim = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _hoverCtrl, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() { _hoverCtrl.dispose(); super.dispose(); }

  void _openBoard(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => _BoardDetailScreen(board: widget.board),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) { setState(() => _hovering = true); _hoverCtrl.forward(); },
      onExit: (_) { setState(() => _hovering = false); _hoverCtrl.reverse(); },
      child: GestureDetector(
        onTap: () => _openBoard(context),
        child: AnimatedBuilder(
          animation: _scaleAnim,
          builder: (_, child) => Transform.scale(scale: _scaleAnim.value, child: child),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Hero(
                  tag: 'board_${widget.board['title']}',
                  child: _SafeImage(
                    url: widget.board['cover'] as String,
                    fallbackText: (widget.board['title'] as String)[0],
                    fallbackColor: const Color(0xFF2A2A2A),
                    fallbackFontSize: 28,
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter, end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                    ),
                  ),
                ),
                // Hover overlay
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: _hovering ? 1.0 : 0.0,
                  child: Container(color: Colors.black.withOpacity(0.2)),
                ),
                Positioned(
                  bottom: 10, left: 10, right: 10,
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(widget.board['title'] as String,
                                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white),
                                overflow: TextOverflow.ellipsis),
                            Text('${widget.board['pins']} Pins',
                                style: GoogleFonts.inter(fontSize: 11, color: Colors.white70)),
                          ],
                        ),
                      ),
                      if (widget.board['secret'] as bool)
                        const Icon(Icons.lock_rounded, color: Colors.white70, size: 14),
                      // More options button (visible on hover)
                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: _hovering ? 1.0 : 0.0,
                        child: GestureDetector(
                          onTap: () => _showBoardOptions(context),
                          child: Container(
                            width: 28, height: 28,
                            margin: const EdgeInsets.only(left: 4),
                            decoration: BoxDecoration(color: Colors.black.withOpacity(0.6), shape: BoxShape.circle),
                            child: const Icon(Icons.more_horiz_rounded, color: Colors.white, size: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showBoardOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(color: Color(0xFF1A1A1A), borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, margin: const EdgeInsets.only(top: 12, bottom: 8), decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2))),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Text(widget.board['title'] as String, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
            ),
            const Divider(color: Colors.white12, height: 1),
            ListTile(leading: const Icon(Icons.edit_outlined, color: Colors.white), title: Text('Edit board', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w500)), onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Edit board...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }),
            ListTile(leading: const Icon(Icons.share_outlined, color: Colors.white), title: Text('Share board', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w500)), onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Sharing board...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }),
            ListTile(leading: const Icon(Icons.merge_outlined, color: Colors.white), title: Text('Merge board', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w500)), onTap: () { Navigator.pop(context); }),
            ListTile(leading: const Icon(Icons.delete_outline_rounded, color: Colors.red), title: Text('Delete board', style: GoogleFonts.inter(color: Colors.red, fontWeight: FontWeight.w500)), onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Board deleted', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Board Detail Screen — New
// ─────────────────────────────────────────────────────────────
class _BoardDetailScreen extends StatelessWidget {
  final Map<String, dynamic> board;

  const _BoardDetailScreen({required this.board});

  static const List<String> _samplePins = [
    'https://images.unsplash.com/photo-1486365227551-f3f90034a57c?w=400',
    'https://images.unsplash.com/photo-1480044965905-02098d419e96?w=400',
    'https://images.unsplash.com/photo-1582794543139-8ac9cb0f7b11?w=400',
    'https://images.unsplash.com/photo-1615280825886-fa817c0a06cc?w=400',
    'https://images.unsplash.com/photo-1535957998253-26ae1ef29506?w=400',
    'https://images.unsplash.com/photo-1590213363762-49b45897b5a7?w=400',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;

    return Scaffold(
      backgroundColor: bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            backgroundColor: bg,
            pinned: true,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios_new_rounded, color: textColor, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(icon: Icon(Icons.share_outlined, color: textColor), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Sharing board...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
              IconButton(icon: Icon(Icons.more_horiz_rounded, color: textColor), onPressed: () {}),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'board_${board['title']}',
                child: _SafeImage(url: board['cover'] as String, fallbackText: (board['title'] as String)[0], fallbackColor: const Color(0xFF2A2A2A), fallbackFontSize: 48),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(board['title'] as String, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w800, color: textColor)),
                    Text('${board['pins']} Pins', style: GoogleFonts.inter(fontSize: 13, color: isDark ? Colors.white54 : Colors.black45)),
                  ])),
                  if (board['secret'] as bool)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: isDark ? const Color(0xFF2A2A2A) : const Color(0xFFF0F0F0), borderRadius: BorderRadius.circular(100)),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.lock_rounded, size: 14, color: isDark ? Colors.white54 : Colors.black54),
                        const SizedBox(width: 4),
                        Text('Secret', style: GoogleFonts.inter(fontSize: 12, color: isDark ? Colors.white54 : Colors.black54)),
                      ]),
                    ),
                ]),
                const SizedBox(height: 16),
                Row(children: [
                  Expanded(child: OutlinedButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening board organiser...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
                    style: OutlinedButton.styleFrom(side: BorderSide(color: isDark ? Colors.white24 : Colors.black26), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)), padding: const EdgeInsets.symmetric(vertical: 12)),
                    child: Text('Organise', style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: textColor)),
                  )),
                  const SizedBox(width: 12),
                  Expanded(child: ElevatedButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Adding pins...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
                    style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)), padding: const EdgeInsets.symmetric(vertical: 12)),
                    child: Text('Add Pins', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w700)),
                  )),
                ]),
              ]),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 6, mainAxisSpacing: 6, childAspectRatio: 0.8),
              delegate: SliverChildBuilderDelegate(
                    (_, i) => ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).push(PageRouteBuilder(
                      opaque: false, barrierColor: Colors.black87,
                      transitionDuration: const Duration(milliseconds: 300),
                      pageBuilder: (_, animation, __) => FadeTransition(opacity: animation, child: _FullScreenPinViewer(imageUrl: _samplePins[i], heroTag: 'board_pin_$i')),
                    )),
                    child: _SafeImage(url: _samplePins[i], fallbackText: '', fallbackColor: const Color(0xFF2A2A2A)),
                  ),
                ),
                childCount: _samplePins.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Collages Tab — UPDATED light/dark
// ─────────────────────────────────────────────────────────────
class _CollagesTab extends StatelessWidget {
  final bool isDark;
  final List<Map<String, dynamic>> collages;

  const _CollagesTab({required this.isDark, required this.collages});

  Color get _bg => isDark ? const Color(0xFF111111) : Colors.white;
  Color get _textColor => isDark ? Colors.white : Colors.black87;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Your Collages', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: _textColor)),
                GestureDetector(
                  onTap: () => _showCreateCollageSheet(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(color: AppTheme.primaryRed, borderRadius: BorderRadius.circular(100)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.add_rounded, color: Colors.white, size: 18),
                      const SizedBox(width: 4),
                      Text('Create', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
                  (_, i) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _CollageCard(collage: collages[i], isDark: isDark),
              ),
              childCount: collages.length,
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }

  void _showCreateCollageSheet(BuildContext context) {
    final sheetBg = isDark ? const Color(0xFF1A1A1A) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;
    final subColor = isDark ? Colors.white54 : Colors.black54;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: sheetBg, borderRadius: const BorderRadius.vertical(top: Radius.circular(24))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: isDark ? Colors.white24 : Colors.black12, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 20),
            Icon(Icons.auto_awesome_mosaic_outlined, color: isDark ? Colors.white54 : Colors.black45, size: 40),
            const SizedBox(height: 12),
            Text('Create a Collage', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: textColor)),
            const SizedBox(height: 8),
            Text('Pick pins from your boards to make a collage', style: GoogleFonts.inter(fontSize: 13, color: subColor), textAlign: TextAlign.center),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)), padding: const EdgeInsets.symmetric(vertical: 14)),
                onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening collage creator...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); },
                child: Text('Choose Pins', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Collage Card — UPDATED light/dark
// ─────────────────────────────────────────────────────────────
class _CollageCard extends StatefulWidget {
  final Map<String, dynamic> collage;
  final bool isDark;

  const _CollageCard({required this.collage, required this.isDark});

  @override
  State<_CollageCard> createState() => _CollageCardState();
}

class _CollageCardState extends State<_CollageCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _hoverCtrl;
  late final Animation<double> _scaleAnim;
  bool _hovering = false;

  @override
  void initState() {
    super.initState();
    _hoverCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 200));
    _scaleAnim = Tween<double>(begin: 1.0, end: 1.03).animate(CurvedAnimation(parent: _hoverCtrl, curve: Curves.easeOut));
  }

  @override
  void dispose() { _hoverCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final images = widget.collage['images'] as List<String>;
    final title = widget.collage['title'] as String;
    final date = widget.collage['date'] as String;
    final isDark = widget.isDark;
    final cardBg = isDark ? const Color(0xFF1E1E1E) : const Color(0xFFF8F8F8);
    final textColor = isDark ? Colors.white : Colors.black87;
    final subColor = isDark ? Colors.white54 : Colors.black45;

    return MouseRegion(
      onEnter: (_) { setState(() => _hovering = true); _hoverCtrl.forward(); },
      onExit: (_) { setState(() => _hovering = false); _hoverCtrl.reverse(); },
      child: AnimatedBuilder(
        animation: _scaleAnim,
        builder: (_, child) => Transform.scale(scale: _scaleAnim.value, child: child),
        child: GestureDetector(
          onTap: () => _openCollage(context, images, title),
          child: Container(
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(isDark ? 0.3 : 0.06), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                  child: Stack(
                    children: [
                      SizedBox(
                        height: 220,
                        child: GridView.count(
                          crossAxisCount: 2,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 2,
                          crossAxisSpacing: 2,
                          children: images.take(4).map((url) => _SafeImage(url: url, fallbackText: '', fallbackColor: const Color(0xFF2A2A2A))).toList(),
                        ),
                      ),
                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: _hovering ? 1.0 : 0.0,
                        child: Container(
                          height: 220,
                          decoration: BoxDecoration(color: Colors.black.withOpacity(0.3)),
                          child: const Center(child: Icon(Icons.open_in_full_rounded, color: Colors.white, size: 36)),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                  child: Row(
                    children: [
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(title, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: textColor)),
                        const SizedBox(height: 2),
                        Text(date, style: GoogleFonts.inter(fontSize: 12, color: subColor)),
                      ])),
                      _CollageActionButton(
                        icon: Icons.share_outlined,
                        isDark: isDark,
                        onTap: () => _shareCollage(context, title),
                      ),
                      const SizedBox(width: 8),
                      _CollageActionButton(
                        icon: Icons.more_horiz_rounded,
                        isDark: isDark,
                        onTap: () => _showCollageOptions(context, title),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openCollage(BuildContext context, List<String> images, String title) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => _CollageDetailScreen(title: title, images: images),
    ));
  }

  void _shareCollage(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Sharing "$title"...', style: GoogleFonts.inter()),
      backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ));
  }

  void _showCollageOptions(BuildContext context, String title) {
    final isDark = widget.isDark;
    final sheetBg = isDark ? const Color(0xFF1A1A1A) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: BoxDecoration(color: sheetBg, borderRadius: const BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, margin: const EdgeInsets.only(top: 12, bottom: 8), decoration: BoxDecoration(color: isDark ? Colors.white24 : Colors.black12, borderRadius: BorderRadius.circular(2))),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12), child: Text(title, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: textColor))),
            Divider(height: 1, color: isDark ? Colors.white12 : Colors.black12),
            ListTile(leading: Icon(Icons.edit_outlined, color: textColor), title: Text('Edit collage', style: GoogleFonts.inter(color: textColor, fontWeight: FontWeight.w500)), onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening editor...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }),
            ListTile(leading: Icon(Icons.share_outlined, color: textColor), title: Text('Share', style: GoogleFonts.inter(color: textColor, fontWeight: FontWeight.w500)), onTap: () { Navigator.pop(context); _shareCollage(context, title); }),
            ListTile(leading: Icon(Icons.download_outlined, color: textColor), title: Text('Download', style: GoogleFonts.inter(color: textColor, fontWeight: FontWeight.w500)), onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Downloading...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }),
            ListTile(leading: const Icon(Icons.delete_outline_rounded, color: Colors.red), title: Text('Delete', style: GoogleFonts.inter(color: Colors.red, fontWeight: FontWeight.w500)), onTap: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('"$title" deleted', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _CollageActionButton extends StatelessWidget {
  final IconData icon;
  final bool isDark;
  final VoidCallback onTap;

  const _CollageActionButton({required this.icon, required this.isDark, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF2A2A2A) : const Color(0xFFEEEEEE),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: isDark ? Colors.white : Colors.black87, size: 18),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Collage Detail Screen
// ─────────────────────────────────────────────────────────────
class _CollageDetailScreen extends StatefulWidget {
  final String title;
  final List<String> images;

  const _CollageDetailScreen({required this.title, required this.images});

  @override
  State<_CollageDetailScreen> createState() => _CollageDetailScreenState();
}

class _CollageDetailScreenState extends State<_CollageDetailScreen> {
  int _selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;
    final bottomBg = isDark ? const Color(0xFF111111) : const Color(0xFFF8F8F8);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg, elevation: 0,
        leading: IconButton(icon: Icon(Icons.arrow_back_ios_new_rounded, color: textColor, size: 20), onPressed: () => Navigator.pop(context)),
        title: Text(widget.title, style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: textColor)),
        centerTitle: true,
        actions: [
          IconButton(icon: Icon(Icons.share_outlined, color: textColor), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Sharing collage...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
          IconButton(icon: Icon(Icons.more_horiz_rounded, color: textColor), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 3, crossAxisSpacing: 3,
              children: widget.images.asMap().entries.map((entry) {
                final i = entry.key; final url = entry.value;
                return GestureDetector(
                  onTap: () {
                    setState(() => _selectedIndex = i);
                    Navigator.of(context).push(PageRouteBuilder(
                      opaque: false, barrierColor: Colors.black87,
                      transitionDuration: const Duration(milliseconds: 300),
                      pageBuilder: (_, animation, __) => FadeTransition(opacity: animation, child: _FullScreenPinViewer(imageUrl: url, heroTag: 'collage_${widget.title}_$i')),
                    ));
                  },
                  child: Hero(
                    tag: 'collage_${widget.title}_$i',
                    child: _SafeImage(url: url, fallbackText: '', fallbackColor: const Color(0xFF2A2A2A)),
                  ),
                );
              }).toList(),
            ),
          ),
          Container(
            padding: EdgeInsets.only(left: 16, right: 16, top: 12, bottom: MediaQuery.of(context).padding.bottom + 12),
            color: bottomBg,
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: Icon(Icons.edit_outlined, size: 18, color: textColor),
                    label: Text('Edit', style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: textColor)),
                    style: OutlinedButton.styleFrom(side: BorderSide(color: isDark ? Colors.white30 : Colors.black26), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)), padding: const EdgeInsets.symmetric(vertical: 12)),
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening editor...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.share_outlined, size: 18, color: Colors.white),
                    label: Text('Share', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w700)),
                    style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)), padding: const EdgeInsets.symmetric(vertical: 12)),
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Sharing collage...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Stat Item — UPDATED light/dark
// ─────────────────────────────────────────────────────────────
class _StatItem extends StatelessWidget {
  final String count, label;
  final bool isDark;
  const _StatItem({required this.count, required this.label, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? Colors.white : Colors.black87;
    final subColor = isDark ? Colors.white.withOpacity(0.45) : Colors.black45;
    return Column(children: [
      Text(count, style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w800, color: textColor)),
      Text(label, style: GoogleFonts.inter(fontSize: 12, color: subColor)),
    ]);
  }
}

// ─────────────────────────────────────────────────────────────
// Follow Toggle Button
// ─────────────────────────────────────────────────────────────
class _FollowToggleButton extends StatefulWidget {
  @override
  State<_FollowToggleButton> createState() => _FollowToggleButtonState();
}

class _FollowToggleButtonState extends State<_FollowToggleButton> {
  bool _following = true;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _following = !_following),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: _following ? const Color(0xFFF0F0F0) : AppTheme.primaryRed,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(_following ? 'Following' : 'Follow',
            style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: _following ? Colors.black87 : Colors.white)),
      ),
    );
  }
}

// ═════════════════════════════════════════════
//  SETTINGS SHEET — UPDATED light/dark
// ═════════════════════════════════════════════
class _SettingsSheet extends StatelessWidget {
  const _SettingsSheet();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppTheme.darkCard : Colors.white;
    const String dpUrl = 'https://images.unsplash.com/photo-1604263439201-171fb8c0fddc?w=400';

    final List<Map<String, dynamic>> items = [
      {'icon': Icons.manage_accounts_outlined, 'label': 'Account management', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const AccountManagementScreen())); }},
      {'icon': Icons.visibility_outlined, 'label': 'Profile visibility', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileVisibilityScreen())); }},
      {'icon': Icons.tune_rounded, 'label': 'Refine your recommendations', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const RefineRecommendationsScreen())); }},
      {'icon': Icons.link_rounded, 'label': 'Claimed external accounts', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const ClaimedAccountsScreen())); }},
      {'icon': Icons.people_outline_rounded, 'label': 'Social permissions', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const SocialPermissionsScreen())); }},
      {'icon': Icons.notifications_none_rounded, 'label': 'Notifications', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsSettingsScreen())); }},
      {'icon': Icons.lock_outline_rounded, 'label': 'Privacy and data', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacySettingsScreen())); }},
      {'icon': Icons.flag_outlined, 'label': 'Reports and violations centre', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportsViolationsScreen())); }},
      {'icon': Icons.science_outlined, 'label': 'Labs', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const LabsScreen())); }},
      {'icon': Icons.login_rounded, 'label': 'Login', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginSettingsScreen())); }, 'noArrow': true},
      {'icon': Icons.person_add_outlined, 'label': 'Add account', 'onTap': () { Navigator.pop(context); _showAddAccountDialog(context); }},
      {'icon': Icons.security_rounded, 'label': 'Security', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const SecuritySettingsScreen())); }},
      {'icon': Icons.logout_rounded, 'label': 'Log out', 'red': true, 'onTap': () { Navigator.pop(context); _showLogoutDialog(context); }, 'noArrow': true},
      {'divider': true},
      {'icon': Icons.support_agent_rounded, 'label': 'Support', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const SupportScreen())); }, 'noArrow': true},
      {'icon': Icons.help_outline_rounded, 'label': 'Help Centre', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpCentreScreen())); }},
      {'icon': Icons.description_outlined, 'label': 'Terms of Service', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const TermsOfServiceScreen())); }},
      {'icon': Icons.privacy_tip_outlined, 'label': 'Privacy Policy', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen())); }},
      {'icon': Icons.info_outline_rounded, 'label': 'About', 'onTap': () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen())); }},
    ];

    return DraggableScrollableSheet(
      initialChildSize: 0.92,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, scrollCtrl) => Container(
        decoration: BoxDecoration(color: bg, borderRadius: const BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          children: [
            Container(width: 40, height: 4, margin: const EdgeInsets.only(top: 12, bottom: 4), decoration: BoxDecoration(color: isDark ? Colors.white24 : Colors.black12, borderRadius: BorderRadius.circular(2))),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(children: [
                GestureDetector(onTap: () => Navigator.pop(context), child: Icon(Icons.close_rounded, color: isDark ? Colors.white : Colors.black87, size: 22)),
                const SizedBox(width: 16),
                Text('Your account', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: isDark ? Colors.white : Colors.black87)),
              ]),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withOpacity(0.08) : const Color(0xFFF8F8F8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: ClipOval(child: _SafeImage(url: dpUrl, width: 48, height: 48, fallbackText: 'S', fallbackColor: const Color(0xFFFFD6C8), fallbackFontSize: 20)),
                title: Text('Sara Ahmed', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: isDark ? Colors.white : Colors.black87)),
                subtitle: Text('View profile', style: GoogleFonts.inter(fontSize: 13, color: AppTheme.mediumGrey)),
                trailing: Icon(Icons.chevron_right_rounded, color: isDark ? Colors.white30 : Colors.black38, size: 20),
                onTap: () => Navigator.pop(context),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 20, bottom: 6),
              child: Align(alignment: Alignment.centerLeft, child: Text('Settings', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.mediumGrey))),
            ),
            Divider(height: 1, color: isDark ? Colors.white12 : Colors.black12),
            Expanded(
              child: ListView.builder(
                controller: scrollCtrl,
                itemCount: items.length,
                itemBuilder: (ctx, i) {
                  final item = items[i];
                  if (item['divider'] == true) {
                    return Divider(height: 20, thickness: 6, color: isDark ? Colors.white.withOpacity(0.08) : const Color(0xFFF0F0F0));
                  }
                  final isRed = item['red'] == true;
                  final noArrow = item['noArrow'] == true;
                  return ListTile(
                    leading: Icon(item['icon'] as IconData, color: isRed ? AppTheme.primaryRed : (isDark ? Colors.white70 : Colors.black87), size: 22),
                    title: Text(item['label'] as String, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w500, color: isRed ? AppTheme.primaryRed : (isDark ? Colors.white : Colors.black87))),
                    trailing: noArrow ? null : Icon(Icons.chevron_right_rounded, color: isDark ? Colors.white30 : Colors.black38, size: 20),
                    onTap: item['onTap'] as VoidCallback,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  static void _showAddAccountDialog(BuildContext context) {
    showDialog(context: context, builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Add account', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
      content: Text('Log in or create a new Pinterest account to switch between accounts easily.', style: GoogleFonts.inter(fontSize: 14, color: AppTheme.mediumGrey)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: GoogleFonts.inter(color: Colors.black87, fontWeight: FontWeight.w600))),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100))), onPressed: () { Navigator.pop(context); }, child: Text('Add', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600))),
      ],
    ));
  }

  static void _showLogoutDialog(BuildContext context) {
    showDialog(context: context, builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Log out?', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
      content: Text('Are you sure you want to log out of your account?', style: GoogleFonts.inter(fontSize: 14, color: AppTheme.mediumGrey)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: GoogleFonts.inter(color: Colors.black87, fontWeight: FontWeight.w600))),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100))), onPressed: () { Navigator.pop(context); }, child: Text('Log out', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600))),
      ],
    ));
  }
}

// ═════════════════════════════════════════════
//  ALL SETTINGS SCREENS — kept from original
//  (AccountManagement, ProfileVisibility, etc.)
//  These remain unchanged below — copy from original
// ═════════════════════════════════════════════

class AccountManagementScreen extends StatefulWidget {
  const AccountManagementScreen({super.key});
  @override
  State<AccountManagementScreen> createState() => _AccountManagementScreenState();
}

class _AccountManagementScreenState extends State<AccountManagementScreen> {
  bool _appSounds = true;
  String _appTheme = 'Light';
  bool _emailConfirmed = false;

  @override
  Widget build(BuildContext context) {
    return _SettingsScaffold(
      title: 'Account management',
      child: ListView(
        children: [
          Padding(padding: const EdgeInsets.fromLTRB(20, 16, 20, 12), child: Text('Make changes to your personal information or account type', style: GoogleFonts.inter(fontSize: 13, color: AppTheme.mediumGrey, height: 1.5))),
          if (!_emailConfirmed)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFFFFF3ED), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFFFD4BA))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Icon(Icons.warning_amber_rounded, color: Color(0xFFE07020), size: 20),
                  const SizedBox(width: 10),
                  Expanded(child: Text('Confirm your email address in case you ever need help with your account', style: GoogleFonts.inter(fontSize: 13, color: Colors.black87, height: 1.4))),
                ]),
                const SizedBox(height: 12),
                Align(alignment: Alignment.centerRight, child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)), padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10)),
                  onPressed: () { setState(() => _emailConfirmed = true); _showSnack(context, 'Confirmation email sent!'); },
                  child: Text('Confirm email address', style: GoogleFonts.inter(fontSize: 13, color: Colors.white, fontWeight: FontWeight.w600)),
                )),
              ]),
            ),
          const SizedBox(height: 8),
          _SectionHeader('  Your account'),
          _SettingsCard(children: [
            _IconTile(icon: Icons.person_outline_rounded, label: 'Personal information', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PersonalInformationScreen()))),
            const Divider(height: 1, indent: 56),
            _InfoNavTile(icon: Icons.email_outlined, label: 'Email address', value: 'sara@example.com', onTap: () => _showEditEmailDialog(context)),
            const Divider(height: 1, indent: 56),
            _InfoNavTile(icon: Icons.lock_outline_rounded, label: 'Password', value: 'Change password', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const _ChangePasswordScreen()))),
            const Divider(height: 1, indent: 56),
            _IconTile(icon: Icons.swap_horiz_rounded, label: 'Convert to personal account', subtitle: 'Disable business tools', onTap: () => _showConvertDialog(context)),
            const Divider(height: 1, indent: 56),
            _InfoNavTile(icon: Icons.dark_mode_outlined, label: 'App theme', value: _appTheme, onTap: () => _showThemePicker(context)),
            const Divider(height: 1, indent: 56),
            _SwitchTile(icon: Icons.volume_up_outlined, label: 'App sounds', subtitle: 'Turn on app sounds', value: _appSounds, onChanged: (v) => setState(() => _appSounds = v)),
          ]),
          const SizedBox(height: 24),
          _SectionHeader('  Deactivation and deletion'),
          _SettingsCard(children: [
            _IconTile(icon: Icons.pause_circle_outline_rounded, label: 'Deactivate account', subtitle: 'Temporarily hide your Pins and profile', onTap: () => _showDeactivateDialog(context)),
            const Divider(height: 1, indent: 56),
            _IconTile(icon: Icons.delete_forever_rounded, label: 'Delete your data and account', subtitle: 'Permanently delete everything', iconColor: AppTheme.primaryRed, textColor: AppTheme.primaryRed, onTap: () => _showDeleteDialog(context)),
          ]),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  void _showEditEmailDialog(BuildContext context) {
    final ctrl = TextEditingController(text: 'sara@example.com');
    showDialog(context: context, builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Edit email', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
      content: TextField(controller: ctrl, autofocus: true, keyboardType: TextInputType.emailAddress, style: GoogleFonts.inter(fontSize: 15), decoration: InputDecoration(filled: true, fillColor: const Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12))),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: GoogleFonts.inter())),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100))), onPressed: () { Navigator.pop(context); _showSnack(context, 'Email updated!'); }, child: Text('Save', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600))),
      ],
    ));
  }

  void _showThemePicker(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    showModalBottomSheet(context: context, backgroundColor: Colors.transparent, builder: (_) => Container(
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 40, height: 4, margin: const EdgeInsets.only(top: 12, bottom: 16), decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(2))),
        Text('App theme', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        ...['Light', 'Dark', 'System default'].map((t) => ListTile(
          title: Text(t, style: GoogleFonts.inter(fontSize: 15)),
          trailing: themeProvider.themeName == t ? const Icon(Icons.check_rounded, color: AppTheme.primaryRed) : null,
          onTap: () { themeProvider.setTheme(t); setState(() => _appTheme = t); Navigator.pop(context); },
        )),
        const SizedBox(height: 16),
      ]),
    ));
  }

  void _showConvertDialog(BuildContext context) {
    showDialog(context: context, builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Convert to personal account?', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
      content: Text('This will disable all business tools including analytics, ads, and rich pins.', style: GoogleFonts.inter(fontSize: 14, color: AppTheme.mediumGrey)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: GoogleFonts.inter())),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100))), onPressed: () { Navigator.pop(context); _showSnack(context, 'Converted to personal account!'); }, child: Text('Convert', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600))),
      ],
    ));
  }

  void _showDeactivateDialog(BuildContext context) {
    showDialog(context: context, builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Deactivate account?', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
      content: Text('Your profile and pins will be hidden temporarily.', style: GoogleFonts.inter(fontSize: 14, color: AppTheme.mediumGrey)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: GoogleFonts.inter())),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100))), onPressed: () { Navigator.pop(context); _showSnack(context, 'Account deactivated'); }, child: Text('Deactivate', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600))),
      ],
    ));
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(context: context, builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Delete account?', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
      content: Text('This will permanently delete everything. This cannot be undone.', style: GoogleFonts.inter(fontSize: 14, color: AppTheme.mediumGrey)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: GoogleFonts.inter())),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100))), onPressed: () { Navigator.pop(context); _showSnack(context, 'Account deleted'); }, child: Text('Delete', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600))),
      ],
    ));
  }

  void _showSnack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg, style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))));
  }
}

class PersonalInformationScreen extends StatefulWidget {
  const PersonalInformationScreen({super.key});
  @override
  State<PersonalInformationScreen> createState() => _PersonalInformationScreenState();
}

class _PersonalInformationScreenState extends State<PersonalInformationScreen> {
  final _nameCtrl = TextEditingController(text: 'Sara Ahmed');
  final _usernameCtrl = TextEditingController(text: 'saraaesthetics');
  final _aboutCtrl = TextEditingController(text: 'Aesthetic lover ✨');
  final _websiteCtrl = TextEditingController(text: '');
  String _gender = 'Female';

  @override
  void dispose() { _nameCtrl.dispose(); _usernameCtrl.dispose(); _aboutCtrl.dispose(); _websiteCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return _SettingsScaffold(
      title: 'Personal information',
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(child: Stack(children: [
            ClipOval(child: _SafeImage(url: 'https://images.unsplash.com/photo-1604263439201-171fb8c0fddc?w=400', width: 90, height: 90, fallbackText: 'S', fallbackColor: const Color(0xFFE60023), fallbackFontSize: 32)),
            Positioned(bottom: 0, right: 0, child: Container(width: 28, height: 28, decoration: const BoxDecoration(color: AppTheme.primaryRed, shape: BoxShape.circle), child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 15))),
          ])),
          const SizedBox(height: 24),
          _buildField('Name', _nameCtrl),
          const SizedBox(height: 16),
          _buildField('Username', _usernameCtrl),
          const SizedBox(height: 16),
          _buildField('About', _aboutCtrl, maxLines: 3),
          const SizedBox(height: 16),
          _buildField('Website', _websiteCtrl, hint: 'Add a link'),
          const SizedBox(height: 20),
          Text('Gender', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black54)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: ['Female', 'Male', 'Non-binary', 'Prefer not to say'].map((opt) {
            final sel = _gender == opt;
            return GestureDetector(onTap: () => setState(() => _gender = opt), child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), decoration: BoxDecoration(color: sel ? AppTheme.primaryRed : const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(100)), child: Text(opt, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: sel ? Colors.white : Colors.black87))));
          }).toList()),
          const SizedBox(height: 28),
          SizedBox(width: double.infinity, child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)), padding: const EdgeInsets.symmetric(vertical: 14)),
            onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Profile updated!', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); },
            child: Text('Save changes', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
          )),
        ],
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller, {int maxLines = 1, String? hint}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black54)),
      const SizedBox(height: 6),
      TextField(controller: controller, maxLines: maxLines, style: GoogleFonts.inter(fontSize: 15, color: Colors.black87), decoration: InputDecoration(hintText: hint, hintStyle: GoogleFonts.inter(color: AppTheme.mediumGrey), filled: true, fillColor: const Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12))),
    ]);
  }
}

class ProfileVisibilityScreen extends StatefulWidget {
  const ProfileVisibilityScreen({super.key});
  @override State<ProfileVisibilityScreen> createState() => _ProfileVisibilityScreenState();
}
class _ProfileVisibilityScreenState extends State<ProfileVisibilityScreen> {
  bool _searchEngines = true, _relatedProfiles = true, _activityStatus = false, _boardsVisible = true, _followersVisible = true;
  String _profileVisibility = 'Public';
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Profile visibility', child: ListView(padding: const EdgeInsets.all(20), children: [
    _SectionHeader('Profile'),
    _SettingsCard(children: [
      _DropdownTile(icon: Icons.public_rounded, label: 'Profile visibility', value: _profileVisibility, options: const ['Public', 'Private'], onChanged: (v) => setState(() => _profileVisibility = v!)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.search_rounded, label: 'Show in search engines', value: _searchEngines, onChanged: (v) => setState(() => _searchEngines = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.people_outline_rounded, label: 'Show in related profiles', value: _relatedProfiles, onChanged: (v) => setState(() => _relatedProfiles = v)),
    ]),
    const SizedBox(height: 20),
    _SectionHeader('Activity'),
    _SettingsCard(children: [
      _SwitchTile(icon: Icons.circle_outlined, label: 'Show activity status', value: _activityStatus, onChanged: (v) => setState(() => _activityStatus = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.grid_view_rounded, label: 'Show boards publicly', value: _boardsVisible, onChanged: (v) => setState(() => _boardsVisible = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.people_rounded, label: 'Show follower count', value: _followersVisible, onChanged: (v) => setState(() => _followersVisible = v)),
    ]),
  ]));
}

class RefineRecommendationsScreen extends StatefulWidget {
  const RefineRecommendationsScreen({super.key});
  @override State<RefineRecommendationsScreen> createState() => _RefineRecommendationsScreenState();
}
class _RefineRecommendationsScreenState extends State<RefineRecommendationsScreen> {
  final List<String> _selectedInterests = ['Aesthetic', 'Nature', 'Travel'];
  final List<String> _allInterests = ['Aesthetic', 'Nature', 'Travel', 'Food', 'Fashion', 'Architecture', 'Art', 'Photography', 'Home Decor', 'Fitness', 'Books', 'Technology', 'DIY', 'Music', 'Animals'];
  bool _basedOnActivity = true, _basedOnBoards = true;
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Refine your recommendations', child: ListView(padding: const EdgeInsets.all(20), children: [
    Text('Customise what you see on your home feed', style: GoogleFonts.inter(fontSize: 13, color: AppTheme.mediumGrey, height: 1.5)),
    const SizedBox(height: 20),
    _SectionHeader('Recommendation sources'),
    _SettingsCard(children: [
      _SwitchTile(icon: Icons.history_rounded, label: 'Based on your activity', value: _basedOnActivity, onChanged: (v) => setState(() => _basedOnActivity = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.dashboard_outlined, label: 'Based on your boards', value: _basedOnBoards, onChanged: (v) => setState(() => _basedOnBoards = v)),
    ]),
    const SizedBox(height: 20),
    _SectionHeader('Your interests'),
    Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))]),
      child: Wrap(spacing: 8, runSpacing: 8, children: _allInterests.map((interest) {
        final selected = _selectedInterests.contains(interest);
        return GestureDetector(onTap: () => setState(() { if (selected) _selectedInterests.remove(interest); else _selectedInterests.add(interest); }), child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8), decoration: BoxDecoration(color: selected ? AppTheme.primaryRed : const Color(0xFFF0F0F0), borderRadius: BorderRadius.circular(100)), child: Text(interest, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: selected ? Colors.white : Colors.black87))));
      }).toList()),
    ),
    const SizedBox(height: 20),
    _SettingsCard(children: [_IconTile(icon: Icons.block_rounded, label: "Manage topics you've hidden", onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('No hidden topics yet', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))))]),
  ]));
}

class ClaimedAccountsScreen extends StatelessWidget {
  const ClaimedAccountsScreen({super.key});
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Claimed external accounts', child: ListView(padding: const EdgeInsets.all(20), children: [
    Text('Claim your website or social accounts to unlock analytics.', style: GoogleFonts.inter(fontSize: 13, color: AppTheme.mediumGrey, height: 1.5)),
    const SizedBox(height: 20),
    _SectionHeader('Connected accounts'),
    _SettingsCard(children: [
      _IconTile(icon: Icons.language_rounded, label: 'Website', subtitle: 'Not connected', trailing: const _ClaimButton(claimed: false), onTap: () => _showClaimDialog(context, 'Website')),
      const Divider(height: 1, indent: 56),
      _IconTile(icon: Icons.camera_alt_outlined, label: 'Instagram', subtitle: 'Not connected', trailing: const _ClaimButton(claimed: false), onTap: () => _showClaimDialog(context, 'Instagram')),
      const Divider(height: 1, indent: 56),
      _IconTile(icon: Icons.play_circle_outline_rounded, label: 'YouTube', subtitle: 'Not connected', trailing: const _ClaimButton(claimed: false), onTap: () => _showClaimDialog(context, 'YouTube')),
      const Divider(height: 1, indent: 56),
      _IconTile(icon: Icons.shopping_bag_outlined, label: 'Etsy', subtitle: 'Not connected', trailing: const _ClaimButton(claimed: false), onTap: () => _showClaimDialog(context, 'Etsy')),
    ]),
  ]));
  void _showClaimDialog(BuildContext context, String platform) {
    showDialog(context: context, builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('Claim $platform', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
      content: Text('Follow the steps to verify ownership of your $platform account.', style: GoogleFonts.inter(fontSize: 14, color: AppTheme.mediumGrey)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: GoogleFonts.inter())),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100))), onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening $platform verification...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }, child: Text('Continue', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600))),
      ],
    ));
  }
}

class _ClaimButton extends StatelessWidget {
  final bool claimed;
  const _ClaimButton({required this.claimed});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5), decoration: BoxDecoration(color: claimed ? Colors.green.withOpacity(0.12) : const Color(0xFFF0F0F0), borderRadius: BorderRadius.circular(100)), child: Text(claimed ? 'Claimed' : 'Claim', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: claimed ? Colors.green : Colors.black87)));
}

class SocialPermissionsScreen extends StatefulWidget {
  const SocialPermissionsScreen({super.key});
  @override State<SocialPermissionsScreen> createState() => _SocialPermissionsScreenState();
}
class _SocialPermissionsScreenState extends State<SocialPermissionsScreen> {
  bool _allowMessages = true, _allowTagging = true, _allowComments = true, _allowMentions = true;
  String _whoCanSeeFollowing = 'Everyone', _whoCanComment = 'Everyone';
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Social permissions', child: ListView(padding: const EdgeInsets.all(20), children: [
    _SectionHeader('Interactions'),
    _SettingsCard(children: [
      _SwitchTile(icon: Icons.message_outlined, label: 'Allow messages', value: _allowMessages, onChanged: (v) => setState(() => _allowMessages = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.local_offer_outlined, label: 'Allow tagging', value: _allowTagging, onChanged: (v) => setState(() => _allowTagging = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.chat_bubble_outline_rounded, label: 'Allow comments', value: _allowComments, onChanged: (v) => setState(() => _allowComments = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.alternate_email_rounded, label: 'Allow mentions', value: _allowMentions, onChanged: (v) => setState(() => _allowMentions = v)),
    ]),
    const SizedBox(height: 20),
    _SectionHeader('Visibility'),
    _SettingsCard(children: [
      _DropdownTile(icon: Icons.people_outline_rounded, label: 'Who can see following', value: _whoCanSeeFollowing, options: const ['Everyone', 'Followers only', 'Only me'], onChanged: (v) => setState(() => _whoCanSeeFollowing = v!)),
      const Divider(height: 1, indent: 56),
      _DropdownTile(icon: Icons.comment_outlined, label: 'Who can comment', value: _whoCanComment, options: const ['Everyone', 'Followers only', 'No one'], onChanged: (v) => setState(() => _whoCanComment = v!)),
    ]),
  ]));
}

class NotificationsSettingsScreen extends StatefulWidget {
  const NotificationsSettingsScreen({super.key});
  @override State<NotificationsSettingsScreen> createState() => _NotificationsSettingsScreenState();
}
class _NotificationsSettingsScreenState extends State<NotificationsSettingsScreen> {
  bool _pushEnabled = true, _emailEnabled = true, _likesNotif = true, _commentsNotif = true, _followsNotif = true, _savesNotif = false, _trendingNotif = true, _weeklyDigest = false, _promotions = false, _pinIdeas = true;
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Notifications', child: ListView(padding: const EdgeInsets.all(20), children: [
    _SectionHeader('Push Notifications'),
    _SettingsCard(children: [_SwitchTile(icon: Icons.notifications_active_rounded, label: 'Push notifications', value: _pushEnabled, onChanged: (v) => setState(() => _pushEnabled = v))]),
    const SizedBox(height: 20),
    _SectionHeader('Activity'),
    _SettingsCard(children: [
      _SwitchTile(icon: Icons.favorite_outline_rounded, label: 'Likes', value: _likesNotif, onChanged: (v) => setState(() => _likesNotif = v), enabled: _pushEnabled),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.chat_bubble_outline_rounded, label: 'Comments', value: _commentsNotif, onChanged: (v) => setState(() => _commentsNotif = v), enabled: _pushEnabled),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.person_add_outlined, label: 'New followers', value: _followsNotif, onChanged: (v) => setState(() => _followsNotif = v), enabled: _pushEnabled),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.bookmark_outline_rounded, label: 'Pin saves', value: _savesNotif, onChanged: (v) => setState(() => _savesNotif = v), enabled: _pushEnabled),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.trending_up_rounded, label: 'Trending pins', value: _trendingNotif, onChanged: (v) => setState(() => _trendingNotif = v), enabled: _pushEnabled),
    ]),
    const SizedBox(height: 20),
    _SectionHeader('Email'),
    _SettingsCard(children: [
      _SwitchTile(icon: Icons.email_outlined, label: 'Email notifications', value: _emailEnabled, onChanged: (v) => setState(() => _emailEnabled = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.newspaper_rounded, label: 'Weekly digest', value: _weeklyDigest, onChanged: (v) => setState(() => _weeklyDigest = v), enabled: _emailEnabled),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.local_offer_outlined, label: 'Promotions & offers', value: _promotions, onChanged: (v) => setState(() => _promotions = v), enabled: _emailEnabled),
    ]),
  ]));
}

class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({super.key});
  @override State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}
class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  bool _privateAccount = false, _searchVisible = true, _activityVisible = true, _personalizedAds = true, _dataSharing = false, _locationData = false;
  String _whoCanMessage = 'Everyone';
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Privacy and data', child: ListView(padding: const EdgeInsets.all(20), children: [
    _SectionHeader('Account Privacy'),
    _SettingsCard(children: [
      _SwitchTile(icon: Icons.lock_outline_rounded, label: 'Private account', value: _privateAccount, onChanged: (v) => setState(() => _privateAccount = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.search_rounded, label: 'Appear in search', value: _searchVisible, onChanged: (v) => setState(() => _searchVisible = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.visibility_outlined, label: 'Show activity status', value: _activityVisible, onChanged: (v) => setState(() => _activityVisible = v)),
    ]),
    const SizedBox(height: 20),
    _SectionHeader('Messaging'),
    _SettingsCard(children: [_DropdownTile(icon: Icons.message_outlined, label: 'Who can message you', value: _whoCanMessage, options: const ['Everyone', 'Followers only', 'No one'], onChanged: (v) => setState(() => _whoCanMessage = v!))]),
    const SizedBox(height: 20),
    _SectionHeader('Data & Ads'),
    _SettingsCard(children: [
      _SwitchTile(icon: Icons.ads_click_rounded, label: 'Personalized ads', value: _personalizedAds, onChanged: (v) => setState(() => _personalizedAds = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.share_outlined, label: 'Data sharing with partners', value: _dataSharing, onChanged: (v) => setState(() => _dataSharing = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.location_on_outlined, label: 'Location-based content', value: _locationData, onChanged: (v) => setState(() => _locationData = v)),
    ]),
    const SizedBox(height: 20),
    _SectionHeader('Your Data'),
    _SettingsCard(children: [
      _IconTile(icon: Icons.download_outlined, label: 'Download your data', onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Data export requested!', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
      const Divider(height: 1, indent: 56),
      _IconTile(icon: Icons.delete_sweep_outlined, label: 'Clear search history', onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Search history cleared!', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
    ]),
  ]));
}

class ReportsViolationsScreen extends StatelessWidget {
  const ReportsViolationsScreen({super.key});
  static const List<Map<String, dynamic>> _items = [
    {'icon': Icons.report_outlined, 'label': 'Report a pin', 'subtitle': 'Report inappropriate content'},
    {'icon': Icons.person_off_outlined, 'label': 'Report a profile', 'subtitle': 'Report an account for violations'},
    {'icon': Icons.copyright_rounded, 'label': 'Report copyright infringement', 'subtitle': 'Submit a DMCA takedown request'},
    {'icon': Icons.shield_outlined, 'label': 'Report harassment', 'subtitle': 'Report bullying or abusive behaviour'},
    {'icon': Icons.history_rounded, 'label': 'View my reports', 'subtitle': 'See your submitted reports'},
  ];
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Reports and violations centre', child: ListView(padding: const EdgeInsets.all(20), children: [
    Text('Help keep Pinterest safe by reporting content that violates our guidelines.', style: GoogleFonts.inter(fontSize: 13, color: AppTheme.mediumGrey, height: 1.5)),
    const SizedBox(height: 20),
    _SettingsCard(children: _items.asMap().entries.map((e) { final i = e.key; final item = e.value; return Column(children: [if (i != 0) const Divider(height: 1, indent: 56), _IconTile(icon: item['icon'] as IconData, label: item['label'] as String, subtitle: item['subtitle'] as String, onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening: ${item['label']}', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))))]); }).toList()),
  ]));
}

class LabsScreen extends StatefulWidget {
  const LabsScreen({super.key});
  @override State<LabsScreen> createState() => _LabsScreenState();
}
class _LabsScreenState extends State<LabsScreen> {
  bool _aiSuggestions = false, _newFeedLayout = false, _betaSearch = false, _videoFirst = false, _collaborativeBoards = true;
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Labs', child: ListView(padding: const EdgeInsets.all(20), children: [
    Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(gradient: LinearGradient(colors: [AppTheme.primaryRed.withOpacity(0.1), Colors.purple.withOpacity(0.1)]), borderRadius: BorderRadius.circular(12)), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [const Icon(Icons.science_outlined, color: AppTheme.primaryRed, size: 22), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Pinterest Labs', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700)), const SizedBox(height: 4), Text('Try experimental features before release.', style: GoogleFonts.inter(fontSize: 12, color: AppTheme.mediumGrey, height: 1.4))]))])),
    const SizedBox(height: 20),
    _SectionHeader('Experimental features'),
    _SettingsCard(children: [
      _SwitchTile(icon: Icons.auto_awesome_rounded, label: 'AI-powered suggestions', value: _aiSuggestions, onChanged: (v) => setState(() => _aiSuggestions = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.grid_view_rounded, label: 'New feed layout', value: _newFeedLayout, onChanged: (v) => setState(() => _newFeedLayout = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.search_rounded, label: 'Enhanced search', value: _betaSearch, onChanged: (v) => setState(() => _betaSearch = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.play_circle_outline_rounded, label: 'Video-first feed', value: _videoFirst, onChanged: (v) => setState(() => _videoFirst = v)),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.group_outlined, label: 'Collaborative boards', value: _collaborativeBoards, onChanged: (v) => setState(() => _collaborativeBoards = v)),
    ]),
  ]));
}

class LoginSettingsScreen extends StatelessWidget {
  const LoginSettingsScreen({super.key});
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Login', child: ListView(padding: const EdgeInsets.all(20), children: [
    _SectionHeader('Login methods'),
    _SettingsCard(children: [
      _IconTile(icon: Icons.email_outlined, label: 'Email', subtitle: 'sara@example.com', onTap: () {}),
      const Divider(height: 1, indent: 56),
      _IconTile(icon: Icons.g_mobiledata_rounded, label: 'Google', subtitle: 'Connected', trailing: const _StatusChip(active: true, label: 'Connected'), onTap: () {}),
      const Divider(height: 1, indent: 56),
      _IconTile(icon: Icons.facebook_rounded, label: 'Facebook', subtitle: 'Not connected', trailing: const _StatusChip(active: false, label: 'Connect'), onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Connecting Facebook...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
    ]),
    const SizedBox(height: 20),
    _SectionHeader('Session'),
    _SettingsCard(children: [_IconTile(icon: Icons.devices_rounded, label: 'Manage active sessions', subtitle: 'See where you are logged in', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const _ActiveSessionsScreen())))]),
  ]));
}

class _StatusChip extends StatelessWidget {
  final bool active;
  final String label;
  const _StatusChip({required this.active, required this.label});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: active ? Colors.green.withOpacity(0.12) : const Color(0xFFF0F0F0), borderRadius: BorderRadius.circular(100)), child: Text(label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: active ? Colors.green : Colors.black87)));
}

class SecuritySettingsScreen extends StatefulWidget {
  const SecuritySettingsScreen({super.key});
  @override State<SecuritySettingsScreen> createState() => _SecuritySettingsScreenState();
}
class _SecuritySettingsScreenState extends State<SecuritySettingsScreen> {
  bool _twoFactor = false, _loginAlerts = true, _biometric = false;
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Security', child: ListView(padding: const EdgeInsets.all(20), children: [
    _SectionHeader('Login & Password'),
    _SettingsCard(children: [
      _IconTile(icon: Icons.lock_reset_rounded, label: 'Change password', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const _ChangePasswordScreen()))),
      const Divider(height: 1, indent: 56),
      _SwitchTile(icon: Icons.fingerprint_rounded, label: 'Biometric login', value: _biometric, onChanged: (v) { setState(() => _biometric = v); if (v) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Biometric login enabled!', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }),
    ]),
    const SizedBox(height: 20),
    _SectionHeader('Two-Factor Authentication'),
    _SettingsCard(children: [
      _SwitchTile(icon: Icons.verified_user_outlined, label: 'Two-factor authentication', value: _twoFactor, onChanged: (v) { setState(() => _twoFactor = v); if (v) _show2FASetup(context); }),
      if (_twoFactor) ...[const Divider(height: 1, indent: 56), _IconTile(icon: Icons.qr_code_rounded, label: 'View backup codes', onTap: () => _showBackupCodes(context))],
    ]),
    const SizedBox(height: 20),
    _SectionHeader('Login Activity'),
    _SettingsCard(children: [
      _SwitchTile(icon: Icons.notifications_active_outlined, label: 'Login alerts', value: _loginAlerts, onChanged: (v) => setState(() => _loginAlerts = v)),
      const Divider(height: 1, indent: 56),
      _IconTile(icon: Icons.devices_rounded, label: 'Manage active sessions', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const _ActiveSessionsScreen()))),
    ]),
  ]));
  void _show2FASetup(BuildContext context) {
    showDialog(context: context, builder: (_) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), title: Text('Setup 2FA', style: GoogleFonts.inter(fontWeight: FontWeight.w700)), content: Column(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.security_rounded, size: 48, color: AppTheme.primaryRed), const SizedBox(height: 12), Text('A verification code will be sent to your phone each time you log in.', style: GoogleFonts.inter(fontSize: 14, color: AppTheme.mediumGrey), textAlign: TextAlign.center)]), actions: [TextButton(onPressed: () { setState(() => _twoFactor = false); Navigator.pop(context); }, child: Text('Cancel', style: GoogleFonts.inter())), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100))), onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('2FA enabled!', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }, child: Text('Enable', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600)))]));
  }
    }
  void _showBackupCodes(BuildContext context) {
    showDialog(context: context, builder: (_) => AlertDialog(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), title: Text('Backup Codes', style: GoogleFonts.inter(fontWeight: FontWeight.w700)), content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Save these codes in a safe place:', style: GoogleFonts.inter(fontSize: 13, color: AppTheme.mediumGrey)), const SizedBox(height: 12), ...['7X2-KP9', '3NQ-W81', '5RT-M4J', '9LD-H62'].map((c) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(8)), child: Text(c, style: GoogleFonts.robotoMono(fontSize: 16, fontWeight: FontWeight.w600)))))]), actions: [ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100))), onPressed: () => Navigator.pop(context), child: Text('Done', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600)))]));
  }


class _ChangePasswordScreen extends StatefulWidget {
  const _ChangePasswordScreen();
  @override State<_ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}
class _ChangePasswordScreenState extends State<_ChangePasswordScreen> {
  final _currentCtrl = TextEditingController();
  final _newCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _showCurrent = false, _showNew = false, _showConfirm = false;
  @override
  void dispose() { _currentCtrl.dispose(); _newCtrl.dispose(); _confirmCtrl.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Change password', child: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
    _PasswordField(controller: _currentCtrl, label: 'Current password', show: _showCurrent, onToggle: () => setState(() => _showCurrent = !_showCurrent)),
    const SizedBox(height: 16),
    _PasswordField(controller: _newCtrl, label: 'New password', show: _showNew, onToggle: () => setState(() => _showNew = !_showNew)),
    const SizedBox(height: 16),
    _PasswordField(controller: _confirmCtrl, label: 'Confirm new password', show: _showConfirm, onToggle: () => setState(() => _showConfirm = !_showConfirm)),
    const SizedBox(height: 28),
    SizedBox(width: double.infinity, child: ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryRed, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)), padding: const EdgeInsets.symmetric(vertical: 14)),
      onPressed: () { if (_newCtrl.text == _confirmCtrl.text && _newCtrl.text.isNotEmpty) { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Password changed!', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); } },
      child: Text('Update password', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600)),
    )),
  ])));
}

class _PasswordField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool show;
  final VoidCallback onToggle;
  const _PasswordField({required this.controller, required this.label, required this.show, required this.onToggle});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black54)),
    const SizedBox(height: 6),
    TextField(controller: controller, obscureText: !show, style: GoogleFonts.inter(fontSize: 15), decoration: InputDecoration(filled: true, fillColor: const Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12), suffixIcon: IconButton(icon: Icon(show ? Icons.visibility_off : Icons.visibility, color: AppTheme.mediumGrey, size: 20), onPressed: onToggle))),
  ]);
}

class _ActiveSessionsScreen extends StatefulWidget {
  const _ActiveSessionsScreen();
  @override State<_ActiveSessionsScreen> createState() => _ActiveSessionsScreenState();
}
class _ActiveSessionsScreenState extends State<_ActiveSessionsScreen> {
  final List<Map<String, dynamic>> _sessions = [
    {'device': 'iPhone 15 Pro', 'location': 'Lahore, Pakistan', 'time': 'Active now', 'icon': Icons.phone_iphone_rounded, 'current': true},
    {'device': 'Chrome on Windows', 'location': 'Islamabad, Pakistan', 'time': '2 days ago', 'icon': Icons.laptop_rounded, 'current': false},
    {'device': 'Safari on iPad', 'location': 'Karachi, Pakistan', 'time': '5 days ago', 'icon': Icons.tablet_mac_rounded, 'current': false},
  ];
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Active sessions', child: ListView(padding: const EdgeInsets.all(20), children: [
    Text('These devices are currently logged into your account.', style: GoogleFonts.inter(fontSize: 13, color: AppTheme.mediumGrey, height: 1.5)),
    const SizedBox(height: 16),
    _SettingsCard(children: _sessions.asMap().entries.map((entry) { final i = entry.key; final s = entry.value; return Column(children: [if (i != 0) const Divider(height: 1, indent: 56), ListTile(leading: Icon(s['icon'] as IconData, color: s['current'] as bool ? AppTheme.primaryRed : Colors.black54), title: Row(children: [Expanded(child: Text(s['device'] as String, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600))), if (s['current'] as bool) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: Colors.green.withOpacity(0.15), borderRadius: BorderRadius.circular(20)), child: Text('This device', style: GoogleFonts.inter(fontSize: 10, color: Colors.green, fontWeight: FontWeight.w600)))]), subtitle: Text('${s['location']} · ${s['time']}', style: GoogleFonts.inter(fontSize: 12, color: AppTheme.mediumGrey)), trailing: s['current'] as bool ? null : TextButton(onPressed: () { setState(() => _sessions.removeAt(i)); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Session removed', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }, child: Text('Remove', style: GoogleFonts.inter(color: AppTheme.primaryRed, fontSize: 13, fontWeight: FontWeight.w600))))]); }).toList()),
  ]));
}

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Support', child: ListView(padding: const EdgeInsets.all(20), children: [
    _SectionHeader('Get help'),
    _SettingsCard(children: [
      _IconTile(icon: Icons.chat_outlined, label: 'Live chat', subtitle: 'Usually responds in a few minutes', onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Connecting to live chat...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
      const Divider(height: 1, indent: 56),
      _IconTile(icon: Icons.email_outlined, label: 'Email support', subtitle: 'support@pinterest.com', onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening email...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
      const Divider(height: 1, indent: 56),
      _IconTile(icon: Icons.bug_report_outlined, label: 'Report a bug', subtitle: 'Help us improve Pinterest', onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening bug report...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
      const Divider(height: 1, indent: 56),
      _IconTile(icon: Icons.star_outline_rounded, label: 'Rate Pinterest', subtitle: 'Share your feedback', onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening App Store...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
    ]),
  ]));
}

class HelpCentreScreen extends StatelessWidget {
  const HelpCentreScreen({super.key});
  static const List<Map<String, String>> _faqs = [
    {'q': 'How do I save a pin?', 'a': 'Tap the "Save" button on any pin to add it to your saved collection. Long-press to choose which board to save it to.'},
    {'q': 'How do I create a board?', 'a': 'Go to your profile, tap "Saved", then the "+" button to create a new board.'},
    {'q': 'How do I report a pin?', 'a': 'Tap the three dots on any pin and select "Report". Choose a reason and we will review it.'},
    {'q': 'How do I change my password?', 'a': 'Go to Settings → Account management → Password → Change password.'},
    {'q': 'Why am I not getting notifications?', 'a': 'Check Settings → Notifications and make sure push notifications are enabled.'},
  ];
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Help Centre', child: ListView(padding: const EdgeInsets.all(20), children: [
    Container(decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)), child: TextField(decoration: InputDecoration(hintText: 'Search for help...', hintStyle: GoogleFonts.inter(color: AppTheme.mediumGrey, fontSize: 14), prefixIcon: const Icon(Icons.search_rounded, color: AppTheme.mediumGrey), border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 14)))),
    const SizedBox(height: 24),
    _SectionHeader('Frequently Asked Questions'),
    ..._faqs.map((faq) => _FaqTile(question: faq['q']!, answer: faq['a']!)),
  ]));
}

class _FaqTile extends StatefulWidget {
  final String question, answer;
  const _FaqTile({required this.question, required this.answer});
  @override State<_FaqTile> createState() => _FaqTileState();
}
class _FaqTileState extends State<_FaqTile> {
  bool _expanded = false;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))]),
    child: ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      title: Text(widget.question, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
      trailing: Icon(_expanded ? Icons.remove_rounded : Icons.add_rounded, color: AppTheme.primaryRed),
      onExpansionChanged: (v) => setState(() => _expanded = v),
      children: [Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), child: Text(widget.answer, style: GoogleFonts.inter(fontSize: 13, color: AppTheme.mediumGrey, height: 1.6)))],
    ),
  );
}

class TermsOfServiceScreen extends StatelessWidget {
  const TermsOfServiceScreen({super.key});
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Terms of Service', child: ListView(padding: const EdgeInsets.all(20), children: [
    Text('Last updated: January 1, 2024', style: GoogleFonts.inter(fontSize: 12, color: AppTheme.mediumGrey)),
    const SizedBox(height: 20),
    const _TermsSection(title: '1. Acceptance of Terms', body: 'By accessing or using Pinterest, you agree to be bound by these Terms of Service and all applicable laws.'),
    const _TermsSection(title: '2. Use License', body: 'Permission is granted to temporarily use Pinterest for personal, non-commercial viewing only.'),
    const _TermsSection(title: '3. User Content', body: 'You retain ownership of content you post on Pinterest. By posting, you grant Pinterest a license to use your content.'),
    const _TermsSection(title: '4. Privacy', body: 'Your use of Pinterest is also governed by our Privacy Policy.'),
    const SizedBox(height: 20),
    OutlinedButton.icon(icon: const Icon(Icons.open_in_browser_rounded, size: 18), label: Text('View full terms online', style: GoogleFonts.inter(fontWeight: FontWeight.w600)), style: OutlinedButton.styleFrom(foregroundColor: AppTheme.primaryRed, side: const BorderSide(color: AppTheme.primaryRed), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)), padding: const EdgeInsets.symmetric(vertical: 12)), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening terms...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
  ]));
}

class _TermsSection extends StatelessWidget {
  final String title, body;
  const _TermsSection({required this.title, required this.body});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)), const SizedBox(height: 8), Text(body, style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF444444), height: 1.6))]));
}

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'Privacy Policy', child: ListView(padding: const EdgeInsets.all(20), children: [
    Text('Last updated: January 1, 2024', style: GoogleFonts.inter(fontSize: 12, color: AppTheme.mediumGrey)),
    const SizedBox(height: 20),
    const _TermsSection(title: 'Information We Collect', body: 'We collect information you provide directly to us, such as when you create an account or upload content.'),
    const _TermsSection(title: 'How We Use Your Information', body: 'We use information to provide, maintain, and improve our services and personalise your experience.'),
    const _TermsSection(title: 'Information Sharing', body: 'We do not share your personal information except with your consent, for legal reasons, or with service providers.'),
    const SizedBox(height: 20),
    OutlinedButton.icon(icon: const Icon(Icons.open_in_browser_rounded, size: 18), label: Text('View full policy online', style: GoogleFonts.inter(fontWeight: FontWeight.w600)), style: OutlinedButton.styleFrom(foregroundColor: AppTheme.primaryRed, side: const BorderSide(color: AppTheme.primaryRed), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)), padding: const EdgeInsets.symmetric(vertical: 12)), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening privacy policy...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
  ]));
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) => _SettingsScaffold(title: 'About', child: ListView(padding: const EdgeInsets.all(20), children: [
    Center(child: Column(children: [
      Container(width: 80, height: 80, decoration: BoxDecoration(color: AppTheme.primaryRed, borderRadius: BorderRadius.circular(20)), child: const Icon(Icons.push_pin_rounded, color: Colors.white, size: 44)),
      const SizedBox(height: 12),
      Text('Pinterest', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w800)),
      Text('Version 12.4.1 (Build 3021)', style: GoogleFonts.inter(fontSize: 12, color: AppTheme.mediumGrey)),
    ])),
    const SizedBox(height: 28),
    _SectionHeader('Legal'),
    _SettingsCard(children: [
      _IconTile(icon: Icons.description_outlined, label: 'Terms of Service', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TermsOfServiceScreen()))),
      const Divider(height: 1, indent: 56),
      _IconTile(icon: Icons.privacy_tip_outlined, label: 'Privacy Policy', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen()))),
      const Divider(height: 1, indent: 56),
      _IconTile(icon: Icons.gavel_rounded, label: 'Cookie policy', onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening Cookie Policy...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))))),
    ]),
    const SizedBox(height: 20),
    _SectionHeader('App Info'),
    _SettingsCard(children: [
      const _InfoTile(label: 'Version', value: '12.4.1'),
      const Divider(height: 1, indent: 16),
      const _InfoTile(label: 'Build', value: '3021'),
      const Divider(height: 1, indent: 16),
      const _InfoTile(label: 'Platform', value: 'Flutter / Dart'),
      const Divider(height: 1, indent: 16),
      const _InfoTile(label: 'Developer', value: 'Pinterest, Inc.'),
    ]),
    const SizedBox(height: 20),
    Center(child: Text('© 2024 Pinterest, Inc. All rights reserved.', style: GoogleFonts.inter(fontSize: 11, color: AppTheme.mediumGrey), textAlign: TextAlign.center)),
  ]));
}

// ═════════════════════════════════════════════
//  SHARED SCAFFOLD — light/dark aware
// ═════════════════════════════════════════════
class _SettingsScaffold extends StatelessWidget {
  final String title;
  final Widget child;
  const _SettingsScaffold({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : const Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: isDark ? AppTheme.darkBackground : Colors.white,
        elevation: 0.5,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20), color: isDark ? Colors.white : Colors.black, onPressed: () => Navigator.pop(context)),
        title: Text(title, style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: isDark ? Colors.white : Colors.black)),
        centerTitle: true,
      ),
      body: child,
    );
  }
}

// ═════════════════════════════════════════════
//  REUSABLE WIDGETS
// ═════════════════════════════════════════════
class _SectionHeader extends StatelessWidget {
  final String text;
  const _SectionHeader(this.text);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 4, bottom: 8, top: 4),
    child: Text(text.toUpperCase(), style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.mediumGrey, letterSpacing: 0.8)),
  );
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingsCard({required this.children});
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(color: isDark ? AppTheme.darkCard : Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))]),
      child: Column(children: children),
    );
  }
}

class _IconTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? textColor;
  final Widget? trailing;

  const _IconTile({required this.icon, required this.label, required this.onTap, this.subtitle, this.iconColor, this.textColor, this.trailing});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: iconColor ?? (isDark ? Colors.white70 : Colors.black87), size: 22),
      title: Text(label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: textColor ?? (isDark ? Colors.white : Colors.black87))),
      subtitle: subtitle != null ? Text(subtitle!, style: GoogleFonts.inter(fontSize: 12, color: AppTheme.mediumGrey)) : null,
      trailing: trailing ?? ((iconColor == null && textColor == null) ? Icon(Icons.chevron_right_rounded, color: isDark ? Colors.white30 : Colors.black38, size: 20) : null),
    );
  }
}

class _InfoNavTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  const _InfoNavTile({required this.icon, required this.label, required this.value, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: isDark ? Colors.white70 : Colors.black87, size: 22),
      title: Text(label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: isDark ? Colors.white : Colors.black87)),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        Text(value, style: GoogleFonts.inter(fontSize: 13, color: AppTheme.mediumGrey)),
        const SizedBox(width: 4),
        Icon(Icons.chevron_right_rounded, color: isDark ? Colors.white30 : Colors.black38, size: 20),
      ]),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool enabled;

  const _SwitchTile({required this.icon, required this.label, required this.value, required this.onChanged, this.subtitle, this.enabled = true});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      leading: Icon(icon, color: enabled ? (isDark ? Colors.white70 : Colors.black87) : Colors.black26, size: 22),
      title: Text(label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: enabled ? (isDark ? Colors.white : Colors.black87) : Colors.black38)),
      subtitle: subtitle != null ? Text(subtitle!, style: GoogleFonts.inter(fontSize: 12, color: enabled ? AppTheme.mediumGrey : Colors.black26)) : null,
      trailing: Switch.adaptive(value: value && enabled, onChanged: enabled ? onChanged : null, activeColor: AppTheme.primaryRed),
    );
  }
}

class _DropdownTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final List<String> options;
  final ValueChanged<String?> onChanged;

  const _DropdownTile({required this.icon, required this.label, required this.value, required this.options, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      leading: Icon(icon, color: isDark ? Colors.white70 : Colors.black87, size: 22),
      title: Text(label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: isDark ? Colors.white : Colors.black87)),
      trailing: DropdownButton<String>(
        value: value, underline: const SizedBox(),
        style: GoogleFonts.inter(fontSize: 13, color: isDark ? Colors.white : Colors.black87, fontWeight: FontWeight.w500),
        dropdownColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
        items: options.map((o) => DropdownMenuItem(value: o, child: Text(o))).toList(),
        onChanged: onChanged,
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label, value;
  const _InfoTile({required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: GoogleFonts.inter(fontSize: 14, color: AppTheme.mediumGrey)),
      Text(value, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
    ]),
  );
}

// ─────────────────────────────────────────────
//  EDIT PROFILE SCREEN
// ─────────────────────────────────────────────
class _EditProfileScreen extends StatefulWidget {
  const _EditProfileScreen();
  @override State<_EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<_EditProfileScreen> {
  final _nameController = TextEditingController(text: 'Sara Ahmed');
  final _usernameController = TextEditingController(text: '@saraaesthetics');
  final _bioController = TextEditingController(text: 'Aesthetic lover ✨');
  final _websiteController = TextEditingController();

  @override
  void dispose() { _nameController.dispose(); _usernameController.dispose(); _bioController.dispose(); _websiteController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white, elevation: 0.5,
        leading: IconButton(icon: const Icon(Icons.close_rounded, color: Colors.black87), onPressed: () => Navigator.pop(context)),
        title: Text('Edit profile', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700, color: Colors.black87)),
        centerTitle: true,
        actions: [TextButton(onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Profile saved!', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))); }, child: Text('Done', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.primaryRed)))],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: Stack(children: [
            ClipOval(child: _SafeImage(url: 'https://images.unsplash.com/photo-1604263439201-171fb8c0fddc?w=400', width: 90, height: 90, fallbackText: 'S', fallbackColor: const Color(0xFFE60023), fallbackFontSize: 32)),
            Positioned(bottom: 0, right: 0, child: GestureDetector(
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening camera...', style: GoogleFonts.inter()), backgroundColor: Colors.black87, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
              child: Container(width: 28, height: 28, decoration: const BoxDecoration(color: AppTheme.primaryRed, shape: BoxShape.circle), child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 15)),
            )),
          ])),
          const SizedBox(height: 28),
          _buildField('Name', _nameController),
          const SizedBox(height: 16),
          _buildField('Username', _usernameController),
          const SizedBox(height: 16),
          _buildField('About', _bioController, maxLines: 3),
          const SizedBox(height: 16),
          _buildField('Website', _websiteController, hint: 'Add a link'),
          const SizedBox(height: 28),
          Text('Gender', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black54)),
          const SizedBox(height: 8),
          _GenderSelector(),
        ]),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller, {int maxLines = 1, String? hint}) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black54)),
      const SizedBox(height: 6),
      TextField(controller: controller, maxLines: maxLines, style: GoogleFonts.inter(fontSize: 15, color: Colors.black87), decoration: InputDecoration(hintText: hint, hintStyle: GoogleFonts.inter(color: AppTheme.mediumGrey), filled: true, fillColor: const Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12))),
    ]);
  }
}

class _GenderSelector extends StatefulWidget {
  @override State<_GenderSelector> createState() => _GenderSelectorState();
}
class _GenderSelectorState extends State<_GenderSelector> {
  String _selected = 'Female';
  final List<String> _options = ['Female', 'Male', 'Non-binary', 'Prefer not to say'];
  @override
  Widget build(BuildContext context) => Wrap(spacing: 8, runSpacing: 8, children: _options.map((opt) {
    final sel = _selected == opt;
    return GestureDetector(onTap: () => setState(() => _selected = opt), child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), decoration: BoxDecoration(color: sel ? AppTheme.primaryRed : const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(100)), child: Text(opt, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: sel ? Colors.white : Colors.black87))));
  }).toList());
}