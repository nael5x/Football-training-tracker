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

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authRepo = context.watch<MockAuthRepository>();
    final selected = authRepo.selectedRole;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: l10n.chooseRole,
        subtitle: l10n.chooseRoleSubtitle,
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
                      _RoleCard(
                        title: l10n.playerRole,
                        description: l10n.playerRoleDesc,
                        icon: Icons.sports_soccer,
                        isSelected: selected == UserRole.player,
                        onTap: () => authRepo.selectRole(UserRole.player),
                      ),
                      const SizedBox(height: 16),
                      _RoleCard(
                        title: l10n.coachRole,
                        description: l10n.coachRoleDesc,
                        icon: Icons.sports,
                        isSelected: selected == UserRole.coach,
                        onTap: () => authRepo.selectRole(UserRole.coach),
                      ),
                      const SizedBox(height: 16),
                      _RoleCard(
                        title: l10n.sportsOrgRole,
                        description: l10n.sportsOrgRoleDesc,
                        icon: Icons.corporate_fare,
                        isSelected: selected == UserRole.sportsOrganization,
                        onTap: () =>
                            authRepo.selectRole(UserRole.sportsOrganization),
                      ),
                      const SizedBox(height: 16),
                      _RoleCard(
                        title: l10n.parentRole,
                        description: l10n.parentRoleDesc,
                        icon: Icons.family_restroom,
                        isSelected: selected == UserRole.parent,
                        onTap: () => authRepo.selectRole(UserRole.parent),
                      ),
                    ],
                  ),
                ),
                AppButton.primary(
                  label: l10n.continueButton,
                  onPressed: () {
                    switch (authRepo.selectedRole) {
                      case UserRole.player:
                      case UserRole.parent:
                        context.push(AppRoutes.onboardingPersonal);
                        break;
                      case UserRole.coach:
                        context.push(AppRoutes.coachTypeSelection);
                        break;
                      case UserRole.sportsOrganization:
                        context.push(AppRoutes.organizationTypeSelection);
                        break;
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleCard({
    required this.title,
    required this.description,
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
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.voltGreen.withValues(alpha: 0.15)
                  : AppColors.surfaceContainerHigh,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 28,
              color: isSelected
                  ? AppColors.voltGreen
                  : AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 16),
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
                  description,
                  style: AppTypography.bodyMd(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
