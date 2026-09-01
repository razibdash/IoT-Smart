import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routes/app_routes.dart';
import '../../services/ads_service.dart';
import '../../services/auth_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 900), _navigateNext);
  }

  void _navigateNext() {
    if (!mounted) return;
    final isLoggedIn = context.read<AuthService>().isLoggedIn;
    final destination = isLoggedIn ? AppRoutes.home : AppRoutes.login;

    if (context.read<AdsService>().showAds) {
      Navigator.of(context).pushReplacementNamed(
        AppRoutes.interstitialAd,
        arguments: destination,
      );
    } else {
      Navigator.of(context).pushReplacementNamed(destination);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.router,
              size: 72,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            const Text(
              'Smart Router Control',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
