import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_e_commerce_mini_app/viewmodels/auth_viewmodel.dart';
import 'package:provider/provider.dart';
import '../auth/login_screen.dart';
import '../bottom_nav_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      setState(() => _opacity = 1.0);
    });

    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;

      final authVM = context.read<AuthViewModel>();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              authVM.isLoggedIn ? const BottomNavScreen() : const LoginScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: Center(
        child: AnimatedOpacity(
          duration: const Duration(seconds: 2),
          opacity: _opacity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('images/app_logo.png', height: 140),

              const SizedBox(height: 20),

              const Text(
                "ShopAura",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E1E1E),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Smart Shopping Experience",
                style: TextStyle(fontSize: 14, color: Color(0xFF6B6B6B)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
