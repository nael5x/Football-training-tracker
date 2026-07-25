import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radii.dart';
import '../theme/app_typography.dart';

enum AppButtonType { primary, secondary, bento }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final IconData? icon;
  final bool fullWidth;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = AppButtonType.primary,
    this.icon,
    this.fullWidth = true,
  });

  const AppButton.primary({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.fullWidth = true,
  }) : type = AppButtonType.primary;

  const AppButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.fullWidth = true,
  }) : type = AppButtonType.secondary;

  const AppButton.bento({
    super.key,
    required this.label,
    required this.onPressed,
    required this.icon,
    this.fullWidth = true,
  }) : type = AppButtonType.bento;

  @override
  Widget build(BuildContext context) {
    if (type == AppButtonType.bento) {
      return _buildBentoButton();
    }

    final isPrimary = type == AppButtonType.primary;
    final bgColor = isPrimary ? AppColors.voltGreen : Colors.transparent;
    final fgColor = isPrimary ? AppColors.onPrimaryFixed : AppColors.voltGreen;
    final border = isPrimary
        ? null
        : Border.all(color: AppColors.voltGreen, width: 1);

    Widget content = SizedBox(
      height: 48,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20, color: fgColor),
              const SizedBox(width: 8),
            ],
            Text(
              label.toUpperCase(),
              style: AppTypography.labelCaps(color: fgColor),
            ),
          ],
        ),
      ),
    );

    final buttonWidget = Container(
      decoration: BoxDecoration(
        color: onPressed != null ? bgColor : AppColors.surfaceContainerHigh,
        borderRadius: AppRadii.borderFull,
        border: border,
        boxShadow: isPrimary && onPressed != null
            ? [
                BoxShadow(
                  color: AppColors.voltGreen.withValues(alpha: 0.3),
                  blurRadius: 15,
                  spreadRadius: 0,
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: AppRadii.borderFull,
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: content,
          ),
        ),
      ),
    );

    return fullWidth
        ? SizedBox(width: double.infinity, child: buttonWidget)
        : buttonWidget;
  }

  Widget _buildBentoButton() {
    return Container(
      height: 96,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: AppRadii.borderLg,
        border: Border.all(color: AppColors.surfaceContainerHigh, width: 1),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: AppRadii.borderLg,
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null)
                  Icon(icon, size: 28, color: AppColors.onSurfaceVariant),
                const SizedBox(height: 8),
                Text(
                  label.toUpperCase(),
                  style: AppTypography.labelCaps(color: AppColors.onSurface),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
