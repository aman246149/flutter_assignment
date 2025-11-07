import 'package:assignment/screens/widgets/wave_progress_bar.dart';
import 'package:assignment/theme/app_color.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 100,
        color: AppColors.surfaceWhite1.withOpacity(0.02),
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Icon(Icons.arrow_back),
            SizedBox(width: 30),
            Expanded(
              child: CustomPaint(
                painter: WaveProgressPainter(
                  progress: 0.5,
                  activeColor: AppColors.primaryAccent,
                  inactiveColor: AppColors.text5,
                  strokeWidth: 1,
                  waveAmplitude: 2,
                  waveFrequency: 0.3,
                ),
              ),
            ),
            SizedBox(width: 30),

            Icon(Icons.close),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(100);
}
