import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/l10n/locale_provider.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/pitch_grid_background.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeProvider = context.watch<LocaleProvider>();
    final currentCode = localeProvider.locale.languageCode;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(title: l10n.selectLanguage, showBackButton: true),
      body: PitchGridBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      _LanguageTile(
                        title: l10n.english,
                        subtitle: 'English',
                        code: 'en',
                        isSelected: currentCode == 'en',
                        onTap: () => localeProvider.setLanguageCode('en'),
                      ),
                      const SizedBox(height: 16),
                      _LanguageTile(
                        title: l10n.arabic,
                        subtitle: 'Arabic (RTL)',
                        code: 'ar',
                        isSelected: currentCode == 'ar',
                        onTap: () => localeProvider.setLanguageCode('ar'),
                      ),
                      const SizedBox(height: 16),
                      _LanguageTile(
                        title: l10n.turkish,
                        subtitle: 'Turkish',
                        code: 'tr',
                        isSelected: currentCode == 'tr',
                        onTap: () => localeProvider.setLanguageCode('tr'),
                      ),
                    ],
                  ),
                ),
                AppButton.primary(
                  label: l10n.continueButton,
                  onPressed: () => context.push(AppRoutes.roleSelection),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String code;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageTile({
    required this.title,
    required this.subtitle,
    required this.code,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      isSelected: isSelected,
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.headlineMd(
                    color: isSelected
                        ? AppColors.voltGreen
                        : AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: AppTypography.bodyMd(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            isSelected ? Icons.check_circle : Icons.circle_outlined,
            color: isSelected ? AppColors.voltGreen : AppColors.outline,
            size: 28,
          ),
        ],
      ),
    );
  }
}
