import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/pitch_grid_background.dart';
import '../../../models/user_role.dart';
import '../../../repositories/mock_auth_repository.dart';

class OrganizationTypeSelectionScreen extends StatelessWidget {
  const OrganizationTypeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authRepo = context.watch<MockAuthRepository>();
    final selected = authRepo.selectedOrgType;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: l10n.organizationTypeTitle,
        subtitle: l10n.organizationTypeSubtitle,
        showBackButton: true,
      ),
      body: PitchGridBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      _OrgTypeCard(
                        title: l10n.academy,
                        icon: Icons.school,
                        isSelected: selected == OrganizationType.academy,
                        onTap: () =>
                            authRepo.selectOrgType(OrganizationType.academy),
                      ),
                      const SizedBox(height: 16),
                      _OrgTypeCard(
                        title: l10n.club,
                        icon: Icons.shield,
                        isSelected: selected == OrganizationType.club,
                        onTap: () =>
                            authRepo.selectOrgType(OrganizationType.club),
                      ),
                      const SizedBox(height: 16),
                      _OrgTypeCard(
                        title: l10n.federation,
                        icon: Icons.flag,
                        isSelected: selected == OrganizationType.federation,
                        onTap: () =>
                            authRepo.selectOrgType(OrganizationType.federation),
                      ),
                      const SizedBox(height: 16),
                      _OrgTypeCard(
                        title: l10n.school,
                        icon: Icons.account_balance,
                        isSelected: selected == OrganizationType.school,
                        onTap: () =>
                            authRepo.selectOrgType(OrganizationType.school),
                      ),
                    ],
                  ),
                ),
                AppButton.primary(
                  label: l10n.continueButton,
                  onPressed: () => context.push(AppRoutes.onboardingPersonal),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OrgTypeCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _OrgTypeCard({
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      isSelected: isSelected,
      onTap: onTap,
      child: Row(
        children: [
          Icon(
            icon,
            size: 28,
            color: isSelected
                ? AppColors.voltGreen
                : AppColors.onSurfaceVariant,
          ),
          const SizedBox(width: 16),
          Text(
            title,
            style: AppTypography.headlineMd(
              color: isSelected ? AppColors.voltGreen : AppColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
