import 'package:flutter/material.dart';
import 'dart:math';

class PurpleCirclesPainter extends CustomPainter {
  final Random random = Random();

   
 @override
  void paint(Canvas canvas, Size size) {
    final colors = [
      const Color(0xFF8067DB),
      const Color(0xFF7E62DB),
    ];

    Color adjustLightness(Color color, double amount) {
      final hsl = HSLColor.fromColor(color);
      final newLightness = (hsl.lightness + amount).clamp(0.0, 1.0);
      return hsl.withLightness(newLightness).toColor();
    }

    // نوزّع الدوائر بشكل متناسق يغطي كل الشاشة
    for (int i = 0; i < 12; i++) {
      final base = colors[i % 2];
      final adjusted = i.isEven
          ? adjustLightness(base, -0.1)
          : adjustLightness(base, 0.1);

      final paint = Paint()
        ..color = adjusted.withValues(alpha: i.isEven ? 0.85 : 0.6)
        ..style = PaintingStyle.fill;

      // توزيع متوازن يغطي الشاشة
      final dx = (i % 3) * (size.width / 3) + random.nextDouble() * 60 - 30;
      final dy = (i ~/ 3) * (size.height / 4) + random.nextDouble() * 80 - 40;
      final radius = random.nextDouble() * 100 + 70;

      canvas.drawCircle(Offset(dx, dy), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
  
  }