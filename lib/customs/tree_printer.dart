import 'package:flutter/material.dart';

class TreePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xffE4E4E4)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path();

    path.moveTo(12, 0);
    path.lineTo(12, 18);

    path.quadraticBezierTo(
      12,
      22,
      16,
      22,
    );

    path.lineTo(24, 22);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}