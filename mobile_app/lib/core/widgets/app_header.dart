import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/locale_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? subtitle;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final bool showLanguageSelector;
  final Widget? action;

  const AppHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.showBackButton = true,
    this.onBackPressed,
    this.showLanguageSelector = false,
    this.action,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final localeProvider = context.watch<LocaleProvider>();

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: showBackButton
          ? IconButton(
              icon: Icon(
                localeProvider.textDirection == TextDirection.rtl
                    ? Icons.chevron_right
                    : Icons.chevron_left,
                color: AppColors.onSurface,
                size: 28,
              ),
              onPressed:
                  onBackPressed ?? () => Navigator.of(context).maybePop(),
            )
          : null,
      title: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: AppTypography.headlineMd(color: AppColors.onSurface),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: AppTypography.labelCaps(color: AppColors.onSurfaceVariant),
            ),
          ],
        ],
      ),
      actions: [
        ?action,
        if (showLanguageSelector)
          PopupMenuButton<String>(
            icon: const Icon(Icons.language, color: AppColors.voltGreen),
            color: AppColors.surfaceContainerHigh,
            onSelected: (code) {
              localeProvider.setLanguageCode(code);
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'en',
                child: Text(
                  'English',
                  style: AppTypography.bodyMd(color: AppColors.onSurface),
                ),
              ),
              PopupMenuItem(
                value: 'ar',
                child: Text(
                  'العربية',
                  style: AppTypography.bodyMd(color: AppColors.onSurface),
                ),
              ),
              PopupMenuItem(
                value: 'tr',
                child: Text(
                  'Türkçe',
                  style: AppTypography.bodyMd(color: AppColors.onSurface),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
