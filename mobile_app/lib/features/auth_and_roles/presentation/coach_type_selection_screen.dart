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

class CoachTypeSelectionScreen extends StatelessWidget {
  const CoachTypeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authRepo = context.watch<MockAuthRepository>();
    final selected = authRepo.selectedCoachType;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: l10n.coachTypeTitle,
        subtitle: l10n.coachTypeSubtitle,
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
                      _CoachTypeCard(
                        title: l10n.headCoach,
                        icon: Icons.person_outline,
                        isSelected: selected == CoachType.headCoach,
                        onTap: () =>
                            authRepo.selectCoachType(CoachType.headCoach),
                      ),
                      const SizedBox(height: 16),
                      _CoachTypeCard(
                        title: l10n.assistantCoach,
                        icon: Icons.people_outline,
                        isSelected: selected == CoachType.assistantCoach,
                        onTap: () =>
                            authRepo.selectCoachType(CoachType.assistantCoach),
                      ),
                      const SizedBox(height: 16),
                      _CoachTypeCard(
                        title: l10n.fitnessCoach,
                        icon: Icons.fitness_center,
                        isSelected: selected == CoachType.fitnessCoach,
                        onTap: () =>
                            authRepo.selectCoachType(CoachType.fitnessCoach),
                      ),
                      const SizedBox(height: 16),
                      _CoachTypeCard(
                        title: l10n.goalkeeperCoach,
                        icon: Icons.front_hand,
                        isSelected: selected == CoachType.goalkeeperCoach,
                        onTap: () =>
                            authRepo.selectCoachType(CoachType.goalkeeperCoach),
                      ),
                    ],
                  ),
                ),
                AppButton.primary(
                  label: l10n.continueButton,
                  onPressed: () => context.push(AppRoutes.coachProfileSetup),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CoachTypeCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _CoachTypeCard({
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
          Expanded(
            child: Text(
              title,
              style: AppTypography.headlineMd(
                color: isSelected ? AppColors.voltGreen : AppColors.onSurface,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
