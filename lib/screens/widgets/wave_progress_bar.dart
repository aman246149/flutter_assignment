
import 'dart:math' as math;

import 'package:flutter/material.dart';

class WaveProgressBar extends StatelessWidget {
  final double progress;
  final Color activeColor;
  final Color inactiveColor;
  final double height;
  final double waveAmplitude;
  final double waveFrequency;

  const WaveProgressBar({
    Key? key,
    required this.progress,
    this.activeColor = Colors.blue,
    this.inactiveColor = Colors.grey,
    this.height = 8,
    this.waveAmplitude = 6,
    this.waveFrequency = 0.08,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: CustomPaint(
        size: Size(double.infinity, height + waveAmplitude * 2),
        painter: WaveProgressPainter(
          progress: progress.clamp(0.0, 1.0),
          activeColor: activeColor,
          inactiveColor: inactiveColor,
          strokeWidth: height,
          waveAmplitude: waveAmplitude,
          waveFrequency: waveFrequency,
        ),
      ),
    );
  }
}

class WaveProgressPainter extends CustomPainter {
  final double progress;
  final Color activeColor;
  final Color inactiveColor;
  final double strokeWidth;
  final double waveAmplitude;
  final double waveFrequency;

  WaveProgressPainter({
    required this.progress,
    required this.activeColor,
    required this.inactiveColor,
    required this.strokeWidth,
    required this.waveAmplitude,
    required this.waveFrequency,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centerY = size.height / 2;
    final progressWidth = size.width * progress;

    // Draw active (filled) wave
    final activePath = Path();
    activePath.moveTo(0, centerY);

    for (double x = 0; x <= progressWidth; x += 1) {
      final y = centerY + math.sin(x * waveFrequency) * waveAmplitude;
      activePath.lineTo(x, y);
    }

    final activePaint = Paint()
      ..color = activeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(activePath, activePaint);

    // Draw inactive (unfilled) wave
    if (progress < 1.0) {
      final inactivePath = Path();
      inactivePath.moveTo(progressWidth, 
          centerY + math.sin(progressWidth * waveFrequency) * waveAmplitude);

      for (double x = progressWidth; x <= size.width; x += 1) {
        final y = centerY + math.sin(x * waveFrequency) * waveAmplitude;
        inactivePath.lineTo(x, y);
      }

      final inactivePaint = Paint()
        ..color = inactiveColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;

      canvas.drawPath(inactivePath, inactivePaint);
    }
  }

  @override
  bool shouldRepaint(WaveProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.inactiveColor != inactiveColor;
  }
}