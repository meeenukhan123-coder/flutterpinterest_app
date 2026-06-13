import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/app_theme.dart';

// ─────────────────────────────────────────────
//  DATA MODEL
// ─────────────────────────────────────────────
class _Category {
  final String name;
  final List<String> images; // exactly 4 URLs

  const _Category({required this.name, required this.images});
}

const List<_Category> _categories = [
  _Category(
    name: 'Desi Fashion Casual',
    images: [
      'https://images.pexels.com/photos/13584934/pexels-photo-13584934.jpeg?w=400&q=80',
      'https://images.pexels.com/photos/5324349/pexels-photo-5324349.jpeg?w=400&q=80',
      'https://images.pexels.com/photos/20788501/pexels-photo-20788501.jpeg?w=400&q=80',
      'https://images.pexels.com/photos/31150690/pexels-photo-31150690.jpeg?w=400&q=80',
    ],
  ),
  _Category(
    name: 'More Aesthetics',
    images: [
      'https://images.pexels.com/photos/7930203/pexels-photo-7930203.jpeg?w=400&q=80',
      'https://images.pexels.com/photos/10330489/pexels-photo-10330489.jpeg?w=400&q=80',
      'https://images.pexels.com/photos/5312872/pexels-photo-5312872.jpeg?w=400&q=80',
      'https://images.pexels.com/photos/7125376/pexels-photo-7125376.jpeg?w=400&q=80',
    ],
  ),
  _Category(
    name: 'Flowers',
    images: [
      'https://images.pexels.com/photos/35235578/pexels-photo-35235578.jpeg?w=400&q=80',
      'https://images.pexels.com/photos/33952257/pexels-photo-33952257.jpeg?w=400&q=80',
      'https://images.pexels.com/photos/36658907/pexels-photo-36658907.jpeg?w=400&q=80',
      'https://images.pexels.com/photos/32396008/pexels-photo-32396008.jpeg?w=400&q=80',
    ],
  ),
  _Category(
    name: 'Sea',
    images: [
      'https://images.unsplash.com/photo-1505118380757-91f5f5632de0?w=400&q=80',
      'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=400&q=80',
      'https://images.unsplash.com/photo-1439405326854-014607f694d7?w=400&q=80',
      'https://images.unsplash.com/photo-1476673160081-cf065607f449?w=400&q=80',
    ],
  ),
  _Category(
    name: 'Nature',
    images: [
      'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=400&q=80',
      'https://images.unsplash.com/photo-1518173946687-a4c8892bbd9f?w=400&q=80',
      'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=400&q=80',
      'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=400&q=80',
    ],
  ),
  _Category(
    name: 'Rain',
    images: [
      'https://images.unsplash.com/photo-1501691223387-dd0500403074?w=400&q=80',
      'https://images.unsplash.com/photo-1428592953211-077101b2021b?w=400&q=80',
      'https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?w=400&q=80',
      'https://images.unsplash.com/photo-1530908295418-a12e326966ba?w=400&q=80',
    ],
  ),
  _Category(
    name: 'Mountain',
    images: [
      'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&q=80',
      'https://images.unsplash.com/photo-1454496522488-7a8e488e8606?w=400&q=80',
      'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=400&q=80',
      'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?w=400&q=80',
    ],
  ),
  _Category(
    name: 'Makeup',
    images: [
      'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=400&q=80',
      'https://images.unsplash.com/photo-1487412840181-6f19bbc0d2d1?w=400&q=80',
      'https://images.unsplash.com/photo-1516975080664-ed2fc6a32937?w=400&q=80',
      'https://images.unsplash.com/photo-1503236823255-94609f598e71?w=400&q=80',
    ],
  ),
  _Category(
    name: 'Hair Style',
    images: [
      'https://images.unsplash.com/photo-1560869713-7d0a29430803?w=400&q=80',
      'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=400&q=80',
      'https://images.unsplash.com/photo-1595476108010-b4d1f102b1b1?w=400&q=80',
      'https://images.unsplash.com/photo-1582095133179-bfd08e2533b4?w=400&q=80',
    ],
  ),
  _Category(
    name: 'Mix',
    images: [
      'https://images.unsplash.com/photo-1490114538077-0a7f8cb49891?w=400&q=80',
      'https://images.unsplash.com/photo-1483985988355-763728e1935b?w=400&q=80',
      'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?w=400&q=80',
      'https://images.unsplash.com/photo-1468276311594-df7cb65d8df6?w=400&q=80',
    ],
  ),
];

// ─────────────────────────────────────────────
//  SEARCH SCREEN
// ─────────────────────────────────────────────
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isSearching = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Opens the Category Detail Screen with a Hero-compatible push
  void _openCategory(_Category category) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, animation, __) => FadeTransition(
          opacity: animation,
          child: _CategoryDetailScreen(category: category),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Search bar ─────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            controller: _controller,
            onChanged: (v) => setState(() => _isSearching = v.isNotEmpty),
            style: GoogleFonts.inter(fontSize: 15),
            decoration: InputDecoration(
              hintText: 'Search for ideas...',
              hintStyle: GoogleFonts.inter(
                color: AppTheme.mediumGrey,
                fontSize: 15,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: AppTheme.mediumGrey,
              ),
              suffixIcon: _isSearching
                  ? IconButton(
                icon: const Icon(
                  Icons.close_rounded,
                  color: AppTheme.mediumGrey,
                ),
                onPressed: () {
                  _controller.clear();
                  setState(() => _isSearching = false);
                },
              )
                  : null,
              filled: true,
              fillColor: isDark ? AppTheme.darkCard : const Color(0xFFF0F0F0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100),
                borderSide: BorderSide.none,
              ),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            ),
          ),
        ),

        // ── Section title ──────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Text(
            'Explore categories',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),

        // ── Category Grid ──────────────────────────────────
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1.1,
            ),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              return _CategoryTile(
                category: _categories[index],
                onTap: () => _openCategory(_categories[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  CATEGORY TILE  —  hover + scale animation
// ─────────────────────────────────────────────
class _CategoryTile extends StatefulWidget {
  final _Category category;
  final VoidCallback onTap;

  const _CategoryTile({required this.category, required this.onTap});

  @override
  State<_CategoryTile> createState() => _CategoryTileState();
}

class _CategoryTileState extends State<_CategoryTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;
  late final Animation<double> _brightness;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    );
    _scale = Tween<double>(begin: 1.0, end: 1.06).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
    );
    _brightness = Tween<double>(begin: 0.55, end: 0.35).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      // Desktop / web hover
      onEnter: (_) => _ctrl.forward(),
      onExit: (_) => _ctrl.reverse(),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTapDown: (_) => _ctrl.forward(),
        onTapUp: (_) {
          _ctrl.reverse();
          widget.onTap();
        },
        onTapCancel: () => _ctrl.reverse(),
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (context, child) {
            return Transform.scale(
              scale: _scale.value,
              child: child,
            );
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // ── 2×2 image grid ────────────────────────
                GridView.count(
                  crossAxisCount: 2,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  mainAxisSpacing: 2,
                  crossAxisSpacing: 2,
                  children: widget.category.images.map((url) {
                    return Image.network(
                      url,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Container(color: const Color(0xFFE0E0E0));
                      },
                      errorBuilder: (context, error, stack) {
                        return Container(
                          color: const Color(0xFFE0E0E0),
                          child: const Icon(
                            Icons.broken_image_outlined,
                            color: Colors.white54,
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),

                // ── Animated gradient overlay ─────────────
                AnimatedBuilder(
                  animation: _brightness,
                  builder: (_, __) => DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(_brightness.value),
                        ],
                        stops: const [0.45, 1.0],
                      ),
                    ),
                  ),
                ),

                // ── Category name ─────────────────────────
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  child: Text(
                    widget.category.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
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

// ─────────────────────────────────────────────
//  CATEGORY DETAIL SCREEN
// ─────────────────────────────────────────────
class _CategoryDetailScreen extends StatelessWidget {
  final _Category category;

  const _CategoryDetailScreen({required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          category.name,
          style: GoogleFonts.inter(fontWeight: FontWeight.w700),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 6,
            mainAxisSpacing: 6,
            childAspectRatio: 0.75, // portrait-style like Pinterest
          ),
          itemCount: category.images.length,
          itemBuilder: (context, index) {
            return _ZoomableImageTile(
              imageUrl: category.images[index],
              tag: '${category.name}_$index',
            );
          },
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  ZOOMABLE IMAGE TILE  —  tap → full-screen
// ─────────────────────────────────────────────
class _ZoomableImageTile extends StatefulWidget {
  final String imageUrl;
  final String tag;

  const _ZoomableImageTile({required this.imageUrl, required this.tag});

  @override
  State<_ZoomableImageTile> createState() => _ZoomableImageTileState();
}

class _ZoomableImageTileState extends State<_ZoomableImageTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.93).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _openFullScreen(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black87,
        transitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (_, animation, __) => FadeTransition(
          opacity: animation,
          child: _FullScreenImageViewer(
            imageUrl: widget.imageUrl,
            tag: widget.tag,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        _openFullScreen(context);
      },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: Hero(
          tag: widget.tag,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.network(
              widget.imageUrl,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  color: const Color(0xFFE0E0E0),
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },
              errorBuilder: (context, error, stack) => Container(
                color: const Color(0xFFE0E0E0),
                child: const Icon(Icons.broken_image_outlined,
                    color: Colors.white54),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  FULL-SCREEN IMAGE VIEWER  —  pinch-to-zoom
// ─────────────────────────────────────────────
class _FullScreenImageViewer extends StatefulWidget {
  final String imageUrl;
  final String tag;

  const _FullScreenImageViewer({
    required this.imageUrl,
    required this.tag,
  });

  @override
  State<_FullScreenImageViewer> createState() => _FullScreenImageViewerState();
}

class _FullScreenImageViewerState extends State<_FullScreenImageViewer>
    with SingleTickerProviderStateMixin {
  final TransformationController _transformCtrl = TransformationController();
  late final AnimationController _animCtrl;
  Animation<Matrix4>? _resetAnimation;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    )..addListener(() {
      if (_resetAnimation != null) {
        _transformCtrl.value = _resetAnimation!.value;
      }
    });
  }

  @override
  void dispose() {
    _transformCtrl.dispose();
    _animCtrl.dispose();
    super.dispose();
  }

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
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Colors.white, size: 28),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.zoom_out_map_rounded,
                color: Colors.white, size: 24),
            tooltip: 'Reset zoom',
            onPressed: _resetZoom,
          ),
        ],
      ),
      body: Center(
        child: Hero(
          tag: widget.tag,
          child: InteractiveViewer(
            transformationController: _transformCtrl,
            minScale: 0.5,
            maxScale: 5.0,
            clipBehavior: Clip.none,
            onInteractionEnd: (details) {
              // auto-reset if zoomed back to less than 1×
              if (_transformCtrl.value.getMaxScaleOnAxis() < 1.0) {
                _resetZoom();
              }
            },
            child: Image.network(
              widget.imageUrl,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return SizedBox(
                  width: 200,
                  height: 200,
                  child: Center(
                    child: CircularProgressIndicator(
                      value: progress.expectedTotalBytes != null
                          ? progress.cumulativeBytesLoaded /
                          progress.expectedTotalBytes!
                          : null,
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stack) => const Icon(
                Icons.broken_image_outlined,
                color: Colors.white54,
                size: 64,
              ),
            ),
          ),
        ),
      ),
    );
  }
}