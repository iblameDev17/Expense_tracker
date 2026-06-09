import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';
import '../services/auth_service.dart';
import '../widgets/glass_card.dart';
import '../widgets/lottie_loader.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    await Future.delayed(const Duration(seconds: 2));

    final user = _authService.currentUser;

    if (!mounted) return;

    if (user != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.primary.withOpacity(0.3),
              Theme.of(context).colorScheme.primaryContainer,
            ],
          ),
        ),
        child: Center(
          child: GlassCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                LottieLoader(
                  size: 120,
                ).animate(delay: 300.ms).fadeIn(duration: 800.ms).scale(),
                const SizedBox(height: 30),
                const Text(
                  'Expense Tracker',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate(delay: 600.ms).fadeIn().slideY(
                  begin: 0.2,
                  end: 0.0,
                  curve: Curves.elasticOut,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Track your spending effortlessly',
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ).animate(delay: 900.ms).fadeIn().slideY(
                  begin: 0.2,
                  end: 0.0,
                  curve: Curves.elasticOut,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

