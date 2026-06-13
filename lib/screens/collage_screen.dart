import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/app_theme.dart';

class CollageScreen extends StatefulWidget {
  const CollageScreen({super.key});

  @override
  State<CollageScreen> createState() => _CollageScreenState();
}

class _CollageScreenState extends State<CollageScreen> {
  final List<String> _selectedImages = [];

  static const List<String> _sampleImages = [
    'https://images.unsplash.com/photo-1486365227551-f3f90034a57c?w=400&q=80',
    'https://images.unsplash.com/photo-1480044965905-02098d419e96?w=400&q=80',
    'https://images.unsplash.com/photo-1582794543139-8ac9cb0f7b11?w=400&q=80',
    'https://images.unsplash.com/photo-1615280825886-fa817c0a06cc?w=400&q=80',
    'https://images.unsplash.com/photo-1732127747097-ada03b0a8a20?w=400&q=80',
    'https://images.unsplash.com/photo-1672072958276-1ea7ba801720?w=400&q=80',
    'https://images.unsplash.com/photo-1710036199719-e380ebf1feb0?w=400&q=80',
    'https://images.unsplash.com/photo-1535957998253-26ae1ef29506?w=400&q=80',
    'https://images.unsplash.com/photo-1590213363762-49b45897b5a7?w=400&q=80',
    'https://images.unsplash.com/photo-1523203658085-27859efeaa41?w=400&q=80',
    'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&q=80',
    'https://images.unsplash.com/photo-1518791841217-8f162f1912da?w=400&q=80',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: isDark ? AppTheme.darkBackground : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close_rounded, color: isDark ? Colors.white : Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Create Collage',
            style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : Colors.black87)),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _selectedImages.length >= 2 ? () => _publishCollage(context) : null,
            child: Text('Next',
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: _selectedImages.length >= 2 ? AppTheme.primaryRed : Colors.grey,
                )),
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Collage Preview ──────────────────────────────
          if (_selectedImages.isNotEmpty)
            Container(
              margin: const EdgeInsets.all(16),
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: isDark ? AppTheme.darkCard : Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, 4))],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: _buildCollagePreview(),
              ),
            )
          else
            Container(
              margin: const EdgeInsets.all(16),
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: isDark ? AppTheme.darkCard : const Color(0xFFF0F0F0),
                border: Border.all(color: isDark ? AppTheme.darkBorder : const Color(0xFFE0E0E0), width: 2),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.auto_awesome_mosaic_outlined, size: 48, color: AppTheme.mediumGrey),
                    const SizedBox(height: 8),
                    Text('Select at least 2 images', style: GoogleFonts.inter(color: AppTheme.mediumGrey, fontSize: 14)),
                  ],
                ),
              ),
            ),

          // ── Selected Count ───────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                Text('Your photos',
                    style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : Colors.black87)),
                const Spacer(),
                Text('${_selectedImages.length} selected',
                    style: GoogleFonts.inter(fontSize: 13, color: AppTheme.mediumGrey)),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // ── Image Grid ───────────────────────────────────
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 4,
                mainAxisSpacing: 4,
              ),
              itemCount: _sampleImages.length,
              itemBuilder: (context, index) {
                final url = _sampleImages[index];
                final isSelected = _selectedImages.contains(url);
                final selIndex = _selectedImages.indexOf(url);

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        _selectedImages.remove(url);
                      } else if (_selectedImages.length < 4) {
                        _selectedImages.add(url);
                      }
                    });
                  },
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(url, fit: BoxFit.cover,
                            loadingBuilder: (ctx, child, prog) =>
                            prog == null ? child : Container(color: const Color(0xFFE0E0E0))),
                      ),
                      if (isSelected)
                        Container(
                          decoration: BoxDecoration(
                            color: AppTheme.primaryRed.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      if (isSelected)
                        Positioned(
                          top: 6, right: 6,
                          child: Container(
                            width: 24, height: 24,
                            decoration: const BoxDecoration(
                              color: AppTheme.primaryRed,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text('${selIndex + 1}',
                                  style: GoogleFonts.inter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                            ),
                          ),
                        ),
                      if (!isSelected && _selectedImages.length >= 4)
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(8),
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
  }

  Widget _buildCollagePreview() {
    if (_selectedImages.isEmpty) return const SizedBox();

    if (_selectedImages.length == 1) {
      return Image.network(_selectedImages[0], fit: BoxFit.cover);
    } else if (_selectedImages.length == 2) {
      return Row(
        children: _selectedImages.map((url) =>
            Expanded(child: Image.network(url, fit: BoxFit.cover, height: double.infinity))).toList(),
      );
    } else if (_selectedImages.length == 3) {
      return Row(
        children: [
          Expanded(child: Image.network(_selectedImages[0], fit: BoxFit.cover, height: double.infinity)),
          const SizedBox(width: 2),
          Expanded(
            child: Column(
              children: [
                Expanded(child: Image.network(_selectedImages[1], fit: BoxFit.cover, width: double.infinity)),
                const SizedBox(height: 2),
                Expanded(child: Image.network(_selectedImages[2], fit: BoxFit.cover, width: double.infinity)),
              ],
            ),
          ),
        ],
      );
    } else {
      return Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(child: Image.network(_selectedImages[0], fit: BoxFit.cover, height: double.infinity)),
                const SizedBox(width: 2),
                Expanded(child: Image.network(_selectedImages[1], fit: BoxFit.cover, height: double.infinity)),
              ],
            ),
          ),
          const SizedBox(height: 2),
          Expanded(
            child: Row(
              children: [
                Expanded(child: Image.network(_selectedImages[2], fit: BoxFit.cover, height: double.infinity)),
                const SizedBox(width: 2),
                Expanded(child: Image.network(_selectedImages[3], fit: BoxFit.cover, height: double.infinity)),
              ],
            ),
          ),
        ],
      );
    }
  }

  void _publishCollage(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _CollagePublishSheet(images: _selectedImages),
    );
  }
}

class _CollagePublishSheet extends StatefulWidget {
  final List<String> images;
  const _CollagePublishSheet({required this.images});

  @override
  State<_CollagePublishSheet> createState() => _CollagePublishSheetState();
}

class _CollagePublishSheetState extends State<_CollagePublishSheet> {
  final _titleCtrl = TextEditingController();

  @override
  void dispose() { _titleCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 24, right: 24, top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppTheme.lightGrey, borderRadius: BorderRadius.circular(2)))),
          const SizedBox(height: 20),
          Text('Publish Collage', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w800, color: isDark ? Colors.white : Colors.black87)),
          const SizedBox(height: 16),
          TextField(
            controller: _titleCtrl,
            style: GoogleFonts.inter(fontSize: 14),
            decoration: InputDecoration(
              hintText: 'Add a title',
              hintStyle: GoogleFonts.inter(color: AppTheme.mediumGrey, fontSize: 14),
              filled: true,
              fillColor: isDark ? AppTheme.darkCard : const Color(0xFFF5F5F5),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(32), borderSide: BorderSide.none),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text('Collage published!', style: GoogleFonts.inter()),
                  backgroundColor: Colors.black87,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryRed,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                elevation: 0,
              ),
              child: Text('Publish', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }
}