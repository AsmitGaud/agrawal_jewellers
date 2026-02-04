import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // [UI_LOGIC_MARKER]: Luxury feel fade-in animation setup
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();

    // [BACKEND_REQUIRED_HERE #1]
    // [Logic: Check user session, verify auth token, or pre-fetch global config/rates]
    debugPrint("BACKEND_POINT_#1: Initializing App Session & Auth Check...");

    // [UI_LOGIC_MARKER]: Timer for screen navigation
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        debugPrint("BACKEND_POINT_#2: Navigation Triggered - Moving to HomeScreen");

        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => const HomeScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 800),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF323B8B);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // [UI_LOGIC_MARKER]: Responsive layout condition
            bool isWide = constraints.maxWidth > 768;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: isWide
                      ? _buildTabletLayout(primaryBlue)
                      : _buildMobileLayout(primaryBlue),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // --- MOBILE LAYOUT ---
  Widget _buildMobileLayout(Color primary) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(flex: 2),
        _buildLogo(0.6),
        const Spacer(flex: 2),
        _buildLoader(primary, "Crafting your luxury experience.."),
        const SizedBox(height: 20),
      ],
    );
  }

  // --- TABLET LAYOUT ---
  Widget _buildTabletLayout(Color primary) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(child: _buildLogo(0.4)),
        Container(width: 1, height: 100, color: Colors.grey.shade200),
        Expanded(
          child: _buildLoader(primary, "Loading Agrawal Jewellers Experience"),
        ),
      ],
    );
  }

  // --- Helper: Animated Logo ---
  Widget _buildLogo(double widthFactor) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Image.asset(
        'assets/local/images/jewellery.jpeg',
        // [UI_LOGIC_MARKER]: Responsive width calculation
        width: MediaQuery.of(context).size.width * widthFactor,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          debugPrint("UI_LOGIC: Logo image not found, showing fallback icon.");
          return const Icon(Icons.diamond_outlined, size: 80, color: Color(0xFF323B8B));
        },
      ),
    );
  }

  // --- Helper: Loader Section ---
  Widget _buildLoader(Color primary, String message) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const CupertinoActivityIndicator(radius: 12),
        const SizedBox(height: 20),
        Text(
          message.toUpperCase(),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: primary.withOpacity(0.7),
            letterSpacing: 2.0,
          ),
        ),
      ],
    );
  }
}