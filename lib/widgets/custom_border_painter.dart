import 'dart:math' as math;
import 'package:flutter/material.dart';

class CustomBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path();
    const double waveHeight = 4;
    const double waveLength = 8;

    // Top edge
    path.moveTo(0, waveHeight);
    for (double i = 0; i < size.width; i += waveLength) {
      path.lineTo(i + waveLength / 2, 0);
      path.lineTo(i + waveLength, waveHeight);
    }
    path.lineTo(size.width, waveHeight);

    // Right edge
    for (double i = 0; i < size.height; i += waveLength) {
      path.lineTo(size.width, i + waveLength / 2);
      path.lineTo(size.width - waveHeight, i + waveLength);
    }
    path.lineTo(size.width - waveHeight, size.height);

    // Bottom edge
    for (double i = size.width; i > 0; i -= waveLength) {
      path.lineTo(i - waveLength / 2, size.height);
      path.lineTo(i - waveLength, size.height - waveHeight);
    }
    path.lineTo(0, size.height - waveHeight);

    // Left edge
    for (double i = size.height; i > 0; i -= waveLength) {
      path.lineTo(0, i - waveLength / 2);
      path.lineTo(waveHeight, i - waveLength);
    }
    path.lineTo(waveHeight, 0);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}