import 'package:assignment/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class NextButton extends StatelessWidget {
  final bool enabled;
  final VoidCallback onPressed;
  final double height;
  final double borderRadius;
  final String selectedAsset;
  final String unselectedAsset;

  const NextButton({
    super.key,
    required this.enabled,
    required this.onPressed,
    this.height = 56,
    this.borderRadius = 8,
    this.selectedAsset = AppImages.nextSelected,
    this.unselectedAsset = AppImages.nextUnselected,
  });

  @override
  Widget build(BuildContext context) {
    final assetPath = enabled ? selectedAsset : unselectedAsset;

    final buttonVisual = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        height: height,
        width: double.infinity,
        child: Image.asset(assetPath, fit: BoxFit.cover),
      ).animate().fade(),
    );

    return IgnorePointer(
      ignoring: !enabled,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: enabled ? 1.0 : 0.6,
        child: GestureDetector(onTap: onPressed, child: buttonVisual),
      ),
    );
  }
}
