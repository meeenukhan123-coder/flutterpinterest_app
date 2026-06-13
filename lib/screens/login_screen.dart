// lib/screens/login_screen.dart

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import 'main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {

  final _emailController = TextEditingController();

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;
  late Animation<double> _logoScaleAnimation;
  late List<AnimationController> _floatControllers;

  final List<String> _imageUrls = [
    'https://images.unsplash.com/photo-1448375240586-882707db888b?w=400&h=500&fit=crop',
    'https://images.unsplash.com/photo-1502082553048-f009c37129b9?w=400&h=400&fit=crop',
    'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=400&h=450&fit=crop',
    'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&h=500&fit=crop',
    'https://images.unsplash.com/photo-1519681393784-d120267933ba?w=400&h=420&fit=crop',
    'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400&h=430&fit=crop',
    'https://images.unsplash.com/photo-1570129477492-45c003edd2be?w=400&h=400&fit=crop',
    'https://images.unsplash.com/photo-1523712999610-f77fbcfc3843?w=400&h=460&fit=crop',
  ];

  final List<Color> _placeholderColors = [
    const Color(0xFF4A7C59),
    const Color(0xFF6B9E78),
    const Color(0xFF3D6B52),
    const Color(0xFF8B6914),
    const Color(0xFFD4A96A),
    const Color(0xFFE8704A),
    const Color(0xFF87CEEB),
    const Color(0xFF7BA7BC),
  ];

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    )..forward();

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: Curves.easeOut,
      ),
    );

    _slideAnimation = Tween<double>(
      begin: 40.0,
      end: 0.0,
    ).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: Curves.easeOut,
      ),
    );

    _logoScaleAnimation = Tween<double>(
      begin: 0.4,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: Curves.elasticOut,
      ),
    );

    _floatControllers = List.generate(8, (i) {
      return AnimationController(
        duration: Duration(milliseconds: 2800 + i * 300),
        vsync: this,
      )..repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _fadeController.dispose();

    for (final c in _floatControllers) {
      c.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildGrid(context),
            _buildBottomContent(),
          ],
        ),
      ),
    );
  }

  // ───────────────── GRID ─────────────────

  Widget _buildGrid(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;

    const gap = 5.0;
    final colW = (screenW - gap * 2) / 3;

    return SizedBox(
      height: 280,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [

          // Column 1
          Positioned(
            left: 0,
            top: 0,
            width: colW,
            child: Column(
              children: [
                _animatedTile(0, colW, 118),
                const SizedBox(height: gap),
                _animatedTile(1, colW, 100),
                const SizedBox(height: gap),
                _animatedTile(2, colW, 110),
              ],
            ),
          ),

          // Column 2
          Positioned(
            left: colW + gap,
            top: 30,
            width: colW,
            child: Column(
              children: [
                _animatedTile(3, colW, 135),
                const SizedBox(height: gap),
                _animatedTile(4, colW, 120),
              ],
            ),
          ),

          // Column 3
          Positioned(
            right: 0,
            top: 0,
            width: colW,
            child: Column(
              children: [
                _animatedTile(5, colW, 110),
                const SizedBox(height: gap),
                _animatedTile(6, colW, 125),
                const SizedBox(height: gap),
                _animatedTile(7, colW, 100),
              ],
            ),
          ),

          // Bottom fade
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 100,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.white,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _animatedTile(int idx, double w, double h) {
    return AnimatedBuilder(
      animation: _floatControllers[idx],
      builder: (_, __) {

        final offset =
            math.sin(_floatControllers[idx].value * math.pi) * 5.0;

        return Transform.translate(
          offset: Offset(0, offset),
          child: _imageTile(idx, w, h),
        );
      },
    );
  }

  Widget _imageTile(int idx, double w, double h) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        width: w,
        height: h,
        child: Image.network(
          _imageUrls[idx],
          fit: BoxFit.cover,

          loadingBuilder: (_, child, progress) {
            if (progress == null) return child;

            return Container(
              width: w,
              height: h,
              color: _placeholderColors[idx],
            );
          },

          errorBuilder: (_, __, ___) {
            return Container(
              width: w,
              height: h,
              color: _placeholderColors[idx],
            );
          },
        ),
      ),
    );
  }

  // ─────────────── BOTTOM CONTENT ───────────────

  Widget _buildBottomContent() {
    return AnimatedBuilder(
      animation: _fadeController,
      builder: (_, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Transform.translate(
            offset: Offset(0, _slideAnimation.value),
            child: child,
          ),
        );
      },

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          children: [

            const SizedBox(height: 8),

            // Pinterest Logo
            ScaleTransition(
              scale: _logoScaleAnimation,
              child: Image.network(
                'https://upload.wikimedia.org/wikipedia/commons/0/08/Pinterest-logo.png',
                width: 52,
                height: 52,
                fit: BoxFit.contain,

                errorBuilder: (_, __, ___) {
                  return Container(
                    width: 52,
                    height: 52,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE60023),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        'P',
                        style: GoogleFonts.playfairDisplay(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 14),

            Text(
              'Welcome to Pinterest',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF111111),
              ),
            ),

            const SizedBox(height: 22),

            _buildEmailField(),

            const SizedBox(height: 12),

            _buildContinueButton(),

            const SizedBox(height: 12),

            // GOOGLE BUTTON
            _buildSocialButton(
              label: 'Continue with Google',
              icon: _googleLogo(),
              onPressed: () {

                context.read<AuthProvider>().continueAsGuest();

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MainScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 10),

            // FACEBOOK BUTTON
            _buildSocialButton(
              label: 'Continue with Facebook',
              icon: const Icon(
                Icons.facebook,
                color: Color(0xFF1877F2),
                size: 22,
              ),
              onPressed: () {},
            ),

            const SizedBox(height: 22),

            Text.rich(
              TextSpan(
                style: GoogleFonts.inter(
                  color: Colors.grey,
                  fontSize: 11,
                  height: 1.6,
                ),
                children: const [

                  TextSpan(
                    text:
                    "By continuing, you agree to Pinterest's ",
                  ),

                  TextSpan(
                    text: 'Terms of Service',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      color: Colors.black54,
                    ),
                  ),

                  TextSpan(
                    text:
                    " and acknowledge that you've read our ",
                  ),

                  TextSpan(
                    text: 'Privacy Policy',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      color: Colors.black54,
                    ),
                  ),

                  TextSpan(text: '. '),

                  TextSpan(
                    text: 'Notice at collection',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      color: Colors.black54,
                    ),
                  ),

                  TextSpan(text: '.'),
                ],
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ─────────────── GOOGLE LOGO ───────────────

  Widget _googleLogo() {
    return SvgPicture.network(
      'https://upload.wikimedia.org/wikipedia/commons/c/c1/Google_%22G%22_logo.svg',
      width: 22,
      height: 22,

      placeholderBuilder: (context) {
        return const SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2,
          ),
        );
      },
    );
  }

  // ─────────────── EMAIL FIELD ───────────────

  Widget _buildEmailField() {
    return TextField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      style: GoogleFonts.inter(
        fontSize: 15,
        color: Colors.black87,
      ),

      decoration: InputDecoration(
        hintText: 'Email Address',

        hintStyle: GoogleFonts.inter(
          color: Colors.grey,
          fontSize: 15,
        ),

        filled: true,
        fillColor: const Color(0xFFF0F0F0),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: const BorderSide(
            color: Color(0xFFE60023),
            width: 1.5,
          ),
        ),
      ),
    );
  }

  // ─────────────── CONTINUE BUTTON ───────────────

  Widget _buildContinueButton() {
    return Consumer<AuthProvider>(
      builder: (_, auth, __) {

        return SizedBox(
          width: double.infinity,

          child: ElevatedButton(
            onPressed: auth.authState == AuthState.loading
                ? null
                : () {

              Navigator.pushReplacement(
                context,

                PageRouteBuilder(
                  pageBuilder: (_, a, __) =>
                  const MainScreen(),

                  transitionsBuilder:
                      (_, anim, __, child) {

                    return FadeTransition(
                      opacity: anim,
                      child: child,
                    );
                  },

                  transitionDuration:
                  const Duration(milliseconds: 500),
                ),
              );
            },

            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE60023),
              foregroundColor: Colors.white,

              padding: const EdgeInsets.symmetric(
                vertical: 16,
              ),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32),
              ),

              elevation: 0,
            ),

            child: Text(
              'Continue',

              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      },
    );
  }

  // ─────────────── SOCIAL BUTTON ───────────────

  Widget _buildSocialButton({
    required String label,
    required Widget icon,
    required VoidCallback onPressed,
  }) {

    return SizedBox(
      width: double.infinity,

      child: OutlinedButton(
        onPressed: onPressed,

        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.black87,

          padding: const EdgeInsets.symmetric(
            vertical: 14,
          ),

          side: const BorderSide(
            color: Colors.black12,
            width: 1.5,
          ),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),

          backgroundColor: Colors.white,
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            icon,

            const SizedBox(width: 10),

            Text(
              label,

              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}