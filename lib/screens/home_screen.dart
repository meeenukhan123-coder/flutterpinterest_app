import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const List<Map<String, dynamic>> _pins = [
    {'color': Color(0xFF1B5E20), 'title': 'Green Forest', 'hasText': false, 'creator': 'NatureVibes', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1448375240586-882707db888b?w=600&q=80'},
    {'color': Color(0xFF2E7D32), 'title': 'Waterfall Beauty', 'hasText': false, 'creator': 'WildNature', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1433086966358-54859d0ed716?w=600&q=80'},
    {'color': Color(0xFF388E3C), 'title': 'Foggy Mountains', 'hasText': false, 'creator': 'MountainLife', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=600&q=80'},
    {'color': Color(0xFF43A047), 'title': 'Green Valley', 'hasText': false, 'creator': 'EarthGallery', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?w=600&q=80'},
    {'color': Color(0xFF1565C0), 'title': 'River Calm', 'hasText': false, 'creator': 'NatureArt', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=600&q=80'},
    {'color': Color(0xFF00695C), 'title': 'Tropical Jungle', 'hasText': false, 'creator': 'JungleVibes', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1545558014-8692077e9b5c?w=600&q=80'},
    {'color': Color(0xFF4E342E), 'title': 'Desert Dunes', 'hasText': false, 'creator': 'DesertDreams', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1509316785289-025f5b846b35?w=600&q=80'},
    {'color': Color(0xFF37474F), 'title': 'Snowy Peaks', 'hasText': false, 'creator': 'SnowVibes', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1483921020237-2ff51e8e4b22?w=600&q=80'},
    {'color': Color(0xFF01579B), 'title': 'Lake Reflection', 'hasText': false, 'creator': 'LakeVibes', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1439066615861-d1af74d74000?w=600&q=80'},
    {'color': Color(0xFF006064), 'title': 'Ocean Waves', 'hasText': false, 'creator': 'OceanLife', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1505118380757-91f5f5632de0?w=600&q=80'},

    // 🐦 Birds
    {'color': Color(0xFF1A237E), 'title': 'Flying Eagle', 'hasText': false, 'creator': 'BirdLens', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1611689342806-0863700ce1e4?w=600&q=80'},
    {'color': Color(0xFF880E4F), 'title': 'Flamingo Pink', 'hasText': false, 'creator': 'BirdWorld', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1562690868-60bbe7293e94?w=600&q=80'},
    {'color': Color(0xFF004D40), 'title': 'Parrot Colors', 'hasText': false, 'creator': 'WildBirds', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1516214104703-d870798883c5?w=600&q=80'},
    {'color': Color(0xFF212121), 'title': 'Owl Night', 'hasText': false, 'creator': 'NightBirds', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1543549048-2649a39e9dc8?w=600&q=80'},
    {'color': Color(0xFFF57F17), 'title': 'Toucan Beauty', 'hasText': false, 'creator': 'TropicalBirds', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1590512203701-5ec7e2c0d89e?w=600&q=80'},
    {'color': Color(0xFF1B5E20), 'title': 'Hummingbird', 'hasText': false, 'creator': 'TinyBirds', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1444464666168-49d633b86797?w=600&q=80'},
    {'color': Color(0xFF0D47A1), 'title': 'Kingfisher Blue', 'hasText': false, 'creator': 'KingfisherLens', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1578469645742-46cae010e5d4?w=600&q=80'},
    {'color': Color(0xFFBF360C), 'title': 'Robin Red', 'hasText': false, 'creator': 'GardenBirds', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1552728089-57bdde30beb3?w=600&q=80'},
    {'color': Color(0xFF4A148C), 'title': 'Peacock Glory', 'hasText': false, 'creator': 'PeacockArt', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1615655406736-b37892a9cbb4?w=600&q=80'},


    // ☁️ Sky
    {'color': Color(0xFFE3F2FD), 'title': 'Blue Sky Clouds', 'hasText': false, 'creator': 'SkyGallery', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1504608524841-42584120d693?w=600&q=80'},
    {'color': Color(0xFFF57F17), 'title': 'Golden Sunset', 'hasText': false, 'creator': 'SunsetVibes', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1495616811223-4d98c6e9c869?w=600&q=80'},
    {'color': Color(0xFF0D1B2A), 'title': 'Milky Way Night', 'hasText': false, 'creator': 'StarGazer', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1419242902214-272b3f66ee7a?w=600&q=80'},
    {'color': Color(0xFFE65100), 'title': 'Orange Sunrise', 'hasText': false, 'creator': 'SunriseArt', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=600&q=80'},
    {'color': Color(0xFF4A148C), 'title': 'Purple Dusk', 'hasText': false, 'creator': 'DuskMoments', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1464457312035-3d7d0e0c058e?w=600&q=80'},
    {'color': Color(0xFF1A0033), 'title': 'Aurora Lights', 'hasText': false, 'creator': 'AuroraChaser', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1531366936337-7c912a4589a7?w=600&q=80'},
    {'color': Color(0xFF546E7A), 'title': 'Storm Clouds', 'hasText': false, 'creator': 'StormVibes', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1428592953211-077101b2021b?w=600&q=80'},
    {'color': Color(0xFFFCE4EC), 'title': 'Pink Sunset Sky', 'hasText': false, 'creator': 'PinkSkyLove', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1515549832467-8783363e19b6?w=600&q=80'},

    // 🕌 Islamic
    {'color': Color(0xFF1B3A2F), 'title': 'Grand Mosque', 'hasText': false, 'creator': 'IslamicArt', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1591604466107-ec97de577aff?w=600&q=80'},
    {'color': Color(0xFF2C1810), 'title': 'Masjid al-Haram', 'hasText': false, 'creator': 'HolyPlaces', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1564769625673-e6b3a6a7c7b3?w=600&q=80'},
    {'color': Color(0xFF4A3728), 'title': 'Islamic Geometry', 'hasText': false, 'creator': 'IslamicDesign', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&q=80'},
    {'color': Color(0xFF1C3B2E), 'title': 'Mosque at Sunset', 'hasText': false, 'creator': 'MosqueMoments', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1519817650390-64a93db51149?w=600&q=80'},
    {'color': Color(0xFF2A1F3D), 'title': 'Quran & Lamp', 'hasText': false, 'creator': 'FaithVibes', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1585036156171-384164a8c675?w=600&q=80'},
    {'color': Color(0xFF3D2B1F), 'title': 'Arabic Calligraphy', 'hasText': false, 'creator': 'CalligraphyArt', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1609599006353-e629aaabfeae?w=600&q=80'},
    {'color': Color(0xFF1A2F2A), 'title': 'Dome Architecture', 'hasText': false, 'creator': 'IslamicArch', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1542816417-0983c9c9ad53?w=600&q=80'},
    // 🌿 Nature - Fresh
    {'color': Color(0xFF1B4332), 'title': 'Cherry Blossom', 'hasText': false, 'creator': 'BlossomArt', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1522383225653-ed111181a951?w=600&q=80'},
    {'color': Color(0xFF2D4739), 'title': 'Lavender Field', 'hasText': false, 'creator': 'FlowerFields', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1468581264429-2548ef9eb732?w=600&q=80'},
    {'color': Color(0xFF1A3C34), 'title': 'Mossy Rocks', 'hasText': false, 'creator': 'RockNature', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1470770903676-69b98201ea1c?w=600&q=80'},
    {'color': Color(0xFF3B5323), 'title': 'Wheat Fields', 'hasText': false, 'creator': 'FarmVibes', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=600&q=80'},
    {'color': Color(0xFF0C3547), 'title': 'Frozen Lake', 'hasText': false, 'creator': 'WinterNature', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1491555103944-7c647fd857e6?w=600&q=80'},
    {'color': Color(0xFF2C4A3E), 'title': 'Mangrove Roots', 'hasText': false, 'creator': 'CoastalLife', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1446329813274-7c9036bd9a1f?w=600&q=80'},
    {'color': Color(0xFF4A3B1F), 'title': 'Rolling Hills', 'hasText': false, 'creator': 'HillsVibes', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1510784722466-f2aa240c3948?w=600&q=80'},
    {'color': Color(0xFF1C3D2E), 'title': 'Rainforest Canopy', 'hasText': false, 'creator': 'CanopyLife', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=600&q=80'},

    // 🐦 Birds - Fresh
    {'color': Color(0xFF2B1D11), 'title': 'Bald Eagle', 'hasText': false, 'creator': 'EagleWatch', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1611273426858-450d8e3c9fce?w=600&q=80'},
    {'color': Color(0xFF0D3349), 'title': 'Arctic Tern', 'hasText': false, 'creator': 'ArcticBirds', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1567306301408-9b74779a11af?w=600&q=80'},
    {'color': Color(0xFF3B2A1A), 'title': 'Barn Owl', 'hasText': false, 'creator': 'OwlNight', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1559715541-5daf8a0296d0?w=600&q=80'},
    {'color': Color(0xFF1E3A5F), 'title': 'Blue Heron', 'hasText': false, 'creator': 'HeronWatch', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1540979388789-6cee28a1cdc9?w=600&q=80'},
    {'color': Color(0xFF4B3832), 'title': 'Woodpecker', 'hasText': false, 'creator': 'WoodlandBirds', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1548366086-7f1b76106622?w=600&q=80'},
    {'color': Color(0xFF193D2B), 'title': 'Green Lovebird', 'hasText': false, 'creator': 'LoveBirds', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1474511320723-9a56873867b5?w=600&q=80'},
    {'color': Color(0xFF2F1B69), 'title': 'Starling Murmur', 'hasText': false, 'creator': 'FlockArt', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1520987948616-aca067ee3b68?w=600&q=80'},
    {'color': Color(0xFF3D2B00), 'title': 'Golden Pheasant', 'hasText': false, 'creator': 'PheasantArt', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1606567595334-d39972c85dbe?w=600&q=80'},

    // ☁️ Sky - Fresh
    {'color': Color(0xFF0B1A2E), 'title': 'Comet Trail', 'hasText': false, 'creator': 'SpaceVibes', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=600&q=80'},
    {'color': Color(0xFFB84A00), 'title': 'Lava Glow Sky', 'hasText': false, 'creator': 'VolcanoSky', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1464457312035-3d7d0e0c058e?w=600&q=80'},
    {'color': Color(0xFF1F2D40), 'title': 'Foggy Morning', 'hasText': false, 'creator': 'FoggyDawn', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1504198453052-d6b02e8d8e85?w=600&q=80'},
    {'color': Color(0xFF2C1654), 'title': 'Nebula Colors', 'hasText': false, 'creator': 'CosmosArt', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1462332420958-a05d1e002413?w=600&q=80'},
    {'color': Color(0xFF0A2342), 'title': 'Moon Behind Cloud', 'hasText': false, 'creator': 'MoonGlow', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1532767153582-b1a0e5145009?w=600&q=80'},
    {'color': Color(0xFF7A3B00), 'title': 'Red Desert Sky', 'hasText': false, 'creator': 'DesertSky', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1509316785289-025f5b846b35?w=600&q=80'},

    // 🕌 Islamic - Fresh
    {'color': Color(0xFF1A2636), 'title': 'Suleymaniye Mosque', 'hasText': false, 'creator': 'TurkeyMosque', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200?w=600&q=80'},
    {'color': Color(0xFF26374A), 'title': 'Wudu Fountain', 'hasText': false, 'creator': 'MosqueLife', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1564769625673-e6b3a6a7c7b3?w=600&q=80'},
    {'color': Color(0xFF2A1F0E), 'title': 'Old Quran Pages', 'hasText': false, 'creator': 'AncientFaith', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1619845012829-d81f5ac64fcf?w=600&q=80'},
    {'color': Color(0xFF1E2D3D), 'title': 'Mosque Chandelier', 'hasText': false, 'creator': 'MosqueInterior', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1542816417-0983c9c9ad53?w=600&q=80'},
    {'color': Color(0xFF18303A), 'title': 'Kaaba Aerial', 'hasText': false, 'creator': 'HajjViews', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1591604466107-ec97de577aff?w=600&q=80'},
    {'color': Color(0xFF2D1F3D), 'title': 'Arabic Tile Art', 'hasText': false, 'creator': 'TilePatterns', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&q=80'},
    {'color': Color(0xFF1A2A20), 'title': 'Green Dome', 'hasText': false, 'creator': 'ProphetMosque', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1519817650390-64a93db51149?w=600&q=80'},
    {'color': Color(0xFF0F1E2D), 'title': 'Mosque at Fajr', 'hasText': false, 'creator': 'FajrLight', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1609599006353-e629aaabfeae?w=600&q=80'},
    {'color': Color(0xFF26394D), 'title': 'Crescent Moon', 'hasText': false, 'creator': 'MoonNight', 'showDots': true, 'imageUrl': 'https://images.unsplash.com/photo-1532767153582-b1a0e5145009?w=600&q=80'},
  ];

  void _showOptionsBottomSheet(BuildContext context, String creator) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _OptionsBottomSheet(creator: creator),
    );
  }

  // ✅ Full Screen Image Open (Hero Animation)
  void _openFullScreen(BuildContext context, String? imageUrl, String title, Color color, int index) {
    if (imageUrl == null) return;
    Navigator.push(
      context,
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black87,
        pageBuilder: (_, animation, __) => FadeTransition(
          opacity: animation,
          child: _FullScreenImagePage(
            imageUrl: imageUrl,
            title: title,
            heroTag: 'pin_$index',
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);

    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 52, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'For you',
                    style: GoogleFonts.inter(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDEDED),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.auto_fix_high_rounded,
                      color: Colors.black87,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 2),
            sliver: SliverToBoxAdapter(
              child: _MasonryGrid(
                pins: _pins,
                onMoreTap: (creator) => _showOptionsBottomSheet(context, creator),
                onImageTap: (imageUrl, title, color, index) =>
                    _openFullScreen(context, imageUrl, title, color, index),
              ),
            ),
          ),
          const SliverPadding(padding: EdgeInsets.only(bottom: 20)),
        ],
      ),
    );
  }
}

// ✅ Full Screen Image Page
class _FullScreenImagePage extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String heroTag;

  const _FullScreenImagePage({
    required this.imageUrl,
    required this.title,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onVerticalDragEnd: (details) {
          if (details.primaryVelocity! > 300) Navigator.pop(context);
        },
        child: Stack(
          children: [
            Center(
              child: Hero(
                tag: heroTag,
                child: InteractiveViewer(
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.contain,
                    width: double.infinity,
                  ),
                ),
              ),
            ),
            // Close Button
            Positioned(
              top: 50,
              left: 16,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close_rounded, color: Colors.white, size: 20),
                ),
              ),
            ),
            // Bottom Title + Save Button
            Positioned(
              bottom: 40,
              left: 16,
              right: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE60023),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(
                      'Save',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MasonryGrid extends StatelessWidget {
  final List<Map<String, dynamic>> pins;
  final void Function(String creator) onMoreTap;
  final void Function(String? imageUrl, String title, Color color, int index) onImageTap;

  const _MasonryGrid({
    required this.pins,
    required this.onMoreTap,
    required this.onImageTap,
  });

  static const List<double> _leftHeights  = [220, 290, 250, 210, 270, 230, 260, 200, 280, 240, 220, 270];
  static const List<double> _rightHeights = [270, 240, 310, 240, 190, 260, 210, 270, 230, 250, 280, 220];

  @override
  Widget build(BuildContext context) {
    final leftPins  = <Map<String, dynamic>>[];
    final rightPins = <Map<String, dynamic>>[];
    final leftIndexes  = <int>[];
    final rightIndexes = <int>[];

    for (int i = 0; i < pins.length; i++) {
      if (i.isEven) {
        leftPins.add(pins[i]);
        leftIndexes.add(i);
      } else {
        rightPins.add(pins[i]);
        rightIndexes.add(i);
      }
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            children: List.generate(leftPins.length, (i) {
              final pin = leftPins[i];
              final h = _leftHeights[i % _leftHeights.length];
              return Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: SizedBox(
                  height: h,
                  child: _PinCard(
                    index: leftIndexes[i],
                    color: pin['color'] as Color,
                    title: pin['title'] as String,
                    hasText: pin['hasText'] as bool,
                    creator: pin['creator'] as String,
                    showDots: pin['showDots'] as bool,
                    imageUrl: pin['imageUrl'] as String?,
                    onMoreTap: () => onMoreTap(pin['creator'] as String),
                    onImageTap: () => onImageTap(
                      pin['imageUrl'] as String?,
                      pin['title'] as String,
                      pin['color'] as Color,
                      leftIndexes[i],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Column(
            children: List.generate(rightPins.length, (i) {
              final pin = rightPins[i];
              final h = _rightHeights[i % _rightHeights.length];
              return Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: SizedBox(
                  height: h,
                  child: _PinCard(
                    index: rightIndexes[i],
                    color: pin['color'] as Color,
                    title: pin['title'] as String,
                    hasText: pin['hasText'] as bool,
                    creator: pin['creator'] as String,
                    showDots: pin['showDots'] as bool,
                    imageUrl: pin['imageUrl'] as String?,
                    onMoreTap: () => onMoreTap(pin['creator'] as String),
                    onImageTap: () => onImageTap(
                      pin['imageUrl'] as String?,
                      pin['title'] as String,
                      pin['color'] as Color,
                      rightIndexes[i],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _PinCard extends StatefulWidget {
  final int index;
  final Color color;
  final String title;
  final bool hasText;
  final String creator;
  final bool showDots;
  final String? imageUrl;
  final VoidCallback onMoreTap;
  final VoidCallback onImageTap;

  const _PinCard({
    required this.index,
    required this.color,
    required this.title,
    required this.hasText,
    required this.creator,
    required this.showDots,
    required this.onMoreTap,
    required this.onImageTap,
    this.imageUrl,
  });

  @override
  State<_PinCard> createState() => _PinCardState();
}

class _PinCardState extends State<_PinCard> with SingleTickerProviderStateMixin {
  bool _pressed = false;
  bool _hovered = false; // ✅ Hover state

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      // ✅ Hover animation for desktop/web
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) {
          setState(() => _pressed = false);
          widget.onImageTap(); // ✅ Full screen open on tap
        },
        onTapCancel: () => setState(() => _pressed = false),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Image / Color background
              widget.imageUrl != null
                  ? Hero(
                tag: 'pin_${widget.index}',
                child: Image.network(
                  widget.imageUrl!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return Container(color: widget.color);
                  },
                  errorBuilder: (context, error, stack) =>
                      Container(color: widget.color),
                ),
              )
                  : Container(
                color: widget.color,
                child: widget.hasText
                    ? Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(
                    widget.title,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                  ),
                )
                    : Center(
                  child: Icon(
                    Icons.image_outlined,
                    size: 36,
                    color: Colors.white.withOpacity(0.15),
                  ),
                ),
              ),

              // ✅ Hover Gradient Overlay (Pinterest style)
              AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: _hovered || _pressed ? 1.0 : 0.0,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.15),
                        Colors.black.withOpacity(0.55),
                      ],
                    ),
                  ),
                ),
              ),

              // ✅ Hover: Title at bottom
              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                bottom: _hovered || _pressed ? 44 : 30,
                left: 10,
                right: 10,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: _hovered || _pressed ? 1.0 : 0.0,
                  child: Text(
                    widget.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      shadows: [
                        const Shadow(
                          blurRadius: 4,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ✅ Hover: Creator name
              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                bottom: _hovered || _pressed ? 28 : 16,
                left: 10,
                right: 10,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: _hovered || _pressed ? 1.0 : 0.0,
                  child: Text(
                    widget.creator,
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ),

              // 3 dots button
              if (widget.showDots)
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: widget.onMoreTap,
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.4),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.more_horiz_rounded,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ),

              // Save Button
              AnimatedPositioned(
                duration: const Duration(milliseconds: 180),
                bottom: _pressed ? 10 : 8,
                right: 8,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 150),
                  opacity: _pressed || _hovered ? 1.0 : 0.85,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE60023),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(
                      'Save',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionsBottomSheet extends StatelessWidget {
  final String creator;
  const _OptionsBottomSheet({required this.creator});

  @override
  Widget build(BuildContext context) {
    final options = [
      'Follow $creator 🪽',
      'Hide',
      'Share',
      'Copy link',
      'Download image',
      'Add to collage',
      'Report',
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 12, bottom: 4),
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close_rounded, color: Colors.black87, size: 22),
                ),
                const SizedBox(width: 16),
                Text(
                  'Options',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: Color(0xFFE0E0E0), height: 1),
          ...options.map(
                (label) => InkWell(
              onTap: () => Navigator.pop(context),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    label,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _CategoryChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: isSelected ? Colors.black : const Color(0xFFEDEDED),
        borderRadius: BorderRadius.circular(100),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: isSelected ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}