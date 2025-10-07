import 'package:flutter/material.dart';

class DecorationShapePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF59A7F6)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(-682, 166.783)
      ..lineTo(-558.143, 42.9266)
      ..lineTo(579.573, 1180.64)
      ..lineTo(455.717, 1304.5)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
} 