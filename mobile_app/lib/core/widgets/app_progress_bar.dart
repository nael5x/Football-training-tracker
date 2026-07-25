import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radii.dart';

class AppProgressBar extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final double height;
  final Color? color;

  const AppProgressBar({
    super.key,
    required this.progress,
    this.height = 8.0,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);
    final activeColor = color ?? AppColors.voltGreen;

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: AppRadii.borderFull,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Align(
            alignment: AlignmentDirectional.centerStart,
            child: Container(
              width: constraints.maxWidth * clamped,
              height: height,
              decoration: BoxDecoration(
                color: activeColor,
                borderRadius: AppRadii.borderFull,
              ),
            ),
          );
        },
      ),
    );
  }
}
