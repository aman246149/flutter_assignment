import 'dart:math' as math;
import 'package:flutter/material.dart';

class WigglyProgressIndicator extends StatefulWidget {
  const WigglyProgressIndicator({super.key});

  @override
  _WigglyProgressIndicatorState createState() =>
      _WigglyProgressIndicatorState();
}

class _WigglyProgressIndicatorState extends State<WigglyProgressIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          size: const Size(double.infinity, 20),
          painter: _WigglyPainter(_controller.value),
        );
      },
    );
  }
}

class _WigglyPainter extends CustomPainter {
  final double time;

  _WigglyPainter(this.time);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF7A52F4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path();
    const double amplitude = 5;
    const double frequency = 1.5;
    final double progress = size.width * 0.3; // 30% progress

    path.moveTo(0, size.height / 2);

    for (double x = 0; x < progress; x++) {
      final double y = size.height / 2 +
          amplitude * math.sin(frequency * x * 0.1 + time * 2 * math.pi);
      path.lineTo(x, y);
    }

    canvas.drawPath(path, paint);

    final remainingPathPaint = Paint()
      ..color = Colors.grey[800]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final remainingPath = Path();
    remainingPath.moveTo(progress, size.height / 2);

    for (double x = progress; x < size.width; x++) {
      final double y = size.height / 2 +
          amplitude * math.sin(frequency * x * 0.1);
      remainingPath.lineTo(x, y);
    }

    canvas.drawPath(remainingPath, remainingPathPaint);
  }

  @override
  bool shouldRepaint(_WigglyPainter oldDelegate) => oldDelegate.time != time;
}