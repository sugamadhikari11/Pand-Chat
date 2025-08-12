import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  double _textOpacity = 0.0;
  late AnimationController _lottieController;

  @override
  void initState() {
    super.initState();

    // Initialize Lottie animation controller
    _lottieController = AnimationController(vsync: this);

    // Start animation immediately
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _lottieController.forward();
      }
    });

    // Fade in text after 500ms
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _textOpacity = 1.0;
        });
      }
    });

    // Navigate to login after 4.4 seconds
    Future.delayed(const Duration(milliseconds: 4300), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, Routes.login);
      }
    });
  }

  @override
  void dispose() {
    _lottieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Lottie animation with controller for immediate start
            Lottie.asset(
              'assets/lottie/panda_loader.json',
              height: 220,
              controller: _lottieController,
              repeat: true,
              animate: true,
              onLoaded: (composition) {
                // Set the duration and start immediately
                _lottieController.duration = composition.duration;
                _lottieController.forward();
              },
            ),
            const SizedBox(height: 20),
            // Fade in text smoothly
            AnimatedOpacity(
              opacity: _textOpacity,
              duration: const Duration(seconds: 1),
              child: Column(
                children: [
                  Text(
                    "BroChat",
                    style: GoogleFonts.baloo2(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Your cozy panda messaging app 🐼",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.black54,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
