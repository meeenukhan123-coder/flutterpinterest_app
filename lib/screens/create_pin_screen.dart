import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/app_theme.dart';

// This screen is never shown directly —
// Create tab triggers a bottom sheet from MainScreen.
// This file is kept as a placeholder / standalone route.
class CreatePinScreen extends StatelessWidget {
  const CreatePinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Create Pin',
            style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
        backgroundColor:
        isDark ? AppTheme.darkBackground : const Color(0xFFF8F8F8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text('Publish',
                style: GoogleFonts.inter(
                    color: AppTheme.primaryRed,
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: const SizedBox.shrink(),
    );
  }
}