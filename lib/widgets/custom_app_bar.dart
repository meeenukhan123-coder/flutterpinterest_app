import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/app_theme.dart';
import '../screens/inbox_screen.dart';

class PinterestAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;

  const PinterestAppBar({
    super.key,
    this.title,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AppBar(
      backgroundColor:
      isDark ? AppTheme.darkBackground : const Color(0xFFF8F8F8),
      elevation: 0,
      centerTitle: true,
      title: Text(
        title ?? '',
        style: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: isDark ? Colors.white : Colors.black,
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(
            Icons.notifications_outlined,
            color: isDark ? Colors.white : Colors.black87,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const InboxScreen()),
            );
          },
        ),
        IconButton(
          icon: Icon(
            Icons.chat_bubble_outline_rounded,
            color: isDark ? Colors.white : Colors.black87,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const InboxScreen()),
            );
          },
        ),
      ],
    );
  }
}