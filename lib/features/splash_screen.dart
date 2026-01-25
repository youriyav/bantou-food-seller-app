import 'package:innov/core/constants/color.dart';
// --- FIX 1: Add the missing imports ---
import 'package:innov/provider/auth.provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  // No need for a local `auth` variable.

  @override
  void initState() {
    super.initState();

    // --- FIX 2: Consolidate initialization logic ---
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeApp();

    });

    // Configuration for the status bar
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    // Animation setup
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _controller.forward();
  }

  /// Handles app initialization and navigation.
  Future<void> _initializeApp() async {

    // Get the provider instance safely.
    final authProvider = context.read<AuthProvider>();

    // 1. Check if session exists
    await authProvider.checkSession();

    // Wait for the splash screen animation duration.
    await Future.delayed(const Duration(seconds: 3));

    // Ensure the widget is still on screen before navigating.
    if (mounted) {
      _navigateBasedOnAuth(authProvider);
    }
  }

  /// Navigates based on the authentication state.
  void _navigateBasedOnAuth(AuthProvider authProvider) {
    if (authProvider.isAuthenticated) {
      // User is logged in, go to the dashboard.
      context.go('/dashboard');
    } else {
      // User is not logged in, go to the login screen.
      context.go('/login');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Transform.scale(
              scale: 0.75,
              child: Container(
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), color: primary),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Image.asset("assets/images/logo-bantou-food-clean.png", width: 250, height: 250),
                  //Image.asset("assets/images/logo.png")
                  //SvgPicture.asset("assets/images/logo.svg", width: 100, height: 100),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
