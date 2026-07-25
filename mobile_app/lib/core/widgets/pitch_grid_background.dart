import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class PitchGridBackground extends StatelessWidget {
  final Widget child;

  const PitchGridBackground({super.key, required this.child});

  @override
  Widget build(BuildContext meContext) {
    return Stack(
      children: [
        Positioned.fill(child: CustomPaint(painter: _PitchGridPainter())),
        Positioned.fill(child: child),
      ],
    );
  }
}

class _PitchGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.pitchGrid.withValues(alpha: 0.3)
      ..strokeWidth = 1.0;

    const double step = 24.0;

    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
