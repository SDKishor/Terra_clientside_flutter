import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:terra_e_commerce/config/routes/app_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _logoOpacity = 0.0;
  double _logoScale = 0.8;
  double _textOpacity = 0.0;
  double _textOffset = 20.0; // Starts 20 pixels lower

  @override
  void initState() {
    super.initState();
    _animateAndNavigate();
  }

  Future<void> _animateAndNavigate() async {
    // 1. Logo Animation (Starts almost immediately)
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _logoOpacity = 1.0;
          _logoScale = 1.0;
        });
      }
    });

    // 2. Text Animation (Staggered - starts after logo)
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _textOpacity = 1.0;
          _textOffset = 0.0; // Moves to its natural position
        });
      }
    });

    // 3. Logic & Navigation
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isFirstTime = prefs.getBool('isFirstTime') ?? true;

    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    await Future.delayed(const Duration(seconds: 4)); // Total wait time

    if (!mounted) return;

    if (isFirstTime) {
      Navigator.pushReplacementNamed(context, AppRouter.getStarted);
    }else if (isLoggedIn) {
      Navigator.pushReplacementNamed(context, AppRouter.home);
    } else {
      Navigator.pushReplacementNamed(context, AppRouter.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Animation
            AnimatedScale(
              scale: _logoScale,
              duration: const Duration(milliseconds: 1000),
              curve: Curves.easeOutBack,
              child: AnimatedOpacity(
                opacity: _logoOpacity,
                duration: const Duration(milliseconds: 800),
                child: Image.asset(
                  'assets/images/branding/logo.png',
                  width: 180,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Text Animation (Slide + Fade)
            AnimatedPadding(
              duration: const Duration(milliseconds: 1000),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.only(top: _textOffset),
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 1000),
                opacity: _textOpacity,
                child: Column(
                  children: [
                    Text(
                      'TERRA',
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        letterSpacing: 8, // Sophisticated spacing
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'ECO - MARKETPLACE',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        letterSpacing: 2,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}