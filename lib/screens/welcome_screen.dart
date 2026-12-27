import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../services/store_controller.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  final StoreController store;

  const WelcomeScreen({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // رسمات الخلفية
          CustomPaint(painter: _PetDoodlesPainter()),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'images/logo.jpg.jpg',
                    width: 140,
                    height: 140,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.pets,
                      size: 72,
                      color: Color(0xFF0A2E46),
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Text(
                    'Welcome, Customer!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF0A2E46),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'PetFast brings food, treats, grooming, and care essentials for your pets right to your door.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: Color(0xFF4B5563),
                    ),
                  ),
                  const SizedBox(height: 36),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF9CE83B),
                        foregroundColor: const Color(0xFF0A2E46),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        store.role = 'customer';
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => HomeScreen(store: store),
                          ),
                        );
                      },
                      child: const Text(
                        'Start Shopping',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LoginScreen(store: store),
                      ),
                    ),
                    child: const Text(
                      'Already have an account? Sign in',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0A2E46),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PetDoodlesPainter extends CustomPainter {
  static const Color blue = Color(0xFF1D5C8C);
  static const Color lime = Color(0xFF9CE83B);

  Paint _paint(Color color, double opacity) => Paint()
    ..color = color.withValues(alpha: opacity)
    ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.2);

  // يحرك الرسمة لمكانها ويدورها
  void _place(Canvas canvas, Size size, double x, double y, double width,
      double degrees, VoidCallback draw) {
    final sx = size.width / 390;
    final sy = size.height / 844;
    final scale = width / 96 * sx;
    canvas.save();
    canvas.translate((x + width / 2) * sx, (y + width * 0.31) * sy);
    canvas.rotate(degrees * math.pi / 180);
    canvas.scale(scale);
    canvas.translate(-48, -30);
    draw();
    canvas.restore();
  }

  void _bone(Canvas canvas, Color color, double opacity) {
    final path = Path()
      ..moveTo(22, 22)
      ..lineTo(68, 22)
      ..cubicTo(68, 6, 92, 8, 86, 24)
      ..cubicTo(96, 30, 86, 48, 68, 38)
      ..lineTo(22, 38)
      ..cubicTo(4, 48, -6, 30, 4, 24)
      ..cubicTo(-2, 8, 22, 6, 22, 22)
      ..close();
    canvas.drawPath(path, _paint(color, opacity));
  }

  void _fish(Canvas canvas, Color color, Color eye, double opacity) {
    final path = Path()
      ..moveTo(8, 30)
      ..cubicTo(28, 4, 62, 6, 76, 30)
      ..cubicTo(62, 54, 28, 56, 8, 30)
      ..close()
      ..moveTo(70, 30)
      ..lineTo(90, 14)
      ..lineTo(90, 46)
      ..close();
    canvas.drawPath(path, _paint(color, opacity));
    canvas.drawCircle(const Offset(24, 27), 3.5, _paint(eye, opacity));
  }

  void _mouse(Canvas canvas, Color body, Color detail, double opacity) {
    final path = Path()
      ..moveTo(6, 40)
      ..cubicTo(12, 14, 44, 8, 68, 40)
      ..close();
    canvas.drawPath(path, _paint(body, opacity));
    canvas.drawCircle(const Offset(34, 20), 9, _paint(detail, opacity));
    canvas.drawCircle(const Offset(17, 32), 2.5, _paint(Colors.white, 1));
    final tail = Path()
      ..moveTo(68, 40)
      ..cubicTo(90, 40, 70, 58, 92, 52);
    canvas.drawPath(
      tail,
      _paint(detail, opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    _place(canvas, size, 24, 60, 96, -25, () => _bone(canvas, blue, .16));
    _place(canvas, size, 270, 90, 92, 15, () => _fish(canvas, lime, blue, .45));
    _place(canvas, size, 34, 230, 86, -8, () => _mouse(canvas, blue, lime, .20));
    _place(canvas, size, 300, 265, 74, 35, () => _bone(canvas, lime, .40));
    _place(canvas, size, -14, 430, 84, -18, () => _fish(canvas, blue, Colors.white, .14));
    _place(canvas, size, 295, 470, 92, 10, () => _mouse(canvas, lime, blue, .38));
    _place(canvas, size, 40, 740, 80, 20, () => _bone(canvas, blue, .15));
    _place(canvas, size, 250, 745, 110, -12, () => _fish(canvas, lime, blue, .42));
    _place(canvas, size, 160, 30, 66, 8, () => _mouse(canvas, blue, lime, .14));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}