import 'package:flutter/material.dart';
import '../widgets/custom_painters/decoration_shape_painter.dart';
import '../routes/custom_route.dart';
import '../screens/login_screen.dart';
import '../widgets/common/gradient_background.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          Navigator.pushReplacement(
            context,
            CustomPageRoute(child: const LoginScreen()),
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: Stack(
          children: [
            // Forme décorative bleue
            Positioned(
              left: -682,
              top: -452,
              child: CustomPaint(
                size: const Size(1757, 1757),
                painter: DecorationShapePainter(),
              ),
            ),
            
            // Logo au centre
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    width: 239,
                    height: 123,
                  ),
                  const SizedBox(height: 64),
                  const Text(
                    'Athletech',
                    style: TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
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