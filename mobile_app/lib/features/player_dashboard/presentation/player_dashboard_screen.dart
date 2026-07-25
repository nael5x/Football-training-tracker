import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_badge.dart';
import '../../../core/widgets/app_bottom_navigation_bar.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/app_progress_bar.dart';
import '../../../core/widgets/pitch_grid_background.dart';
import '../../../repositories/mock_exercise_repository.dart';
import '../../../repositories/mock_onboarding_repository.dart';

class PlayerDashboardScreen extends StatelessWidget {
  const PlayerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final onboardingRepo = context.watch<MockOnboardingRepository>();
    final exerciseRepo = context.watch<MockExerciseRepository>();
    final playerName = onboardingRepo.profile.fullName.isNotEmpty
        ? onboardingRepo.profile.fullName
        : 'Alex Morgan';

    final exercises = exerciseRepo.exercises;
    final lang = l10n.localeName;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: l10n.appName,
        showBackButton: false,
        showLanguageSelector: true,
      ),
      bottomNavigationBar: const AppBottomNavigationBar(currentIndex: 0),
      body: PitchGridBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Greeting & Profile Bar
                Text(
                  l10n.welcomeBack,
                  style: AppTypography.bodyLg(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                Text(
                  playerName,
                  style: AppTypography.displayLgMobile(
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 20),

                // Stats Dashboard Grid
                Row(
                  children: [
                    Expanded(
                      child: AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.level.toUpperCase(),
                              style: AppTypography.labelCaps(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '12',
                              style: AppTypography.displayLgMobile(
                                color: AppColors.voltGreen,
                              ),
                            ),
                            Text(
                              '4,850 ${l10n.xpPoints}',
                              style: AppTypography.bodyMd(
                                color: AppColors.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.streakDays,
                              style: AppTypography.labelCaps(
                                color: AppColors.onSurfaceVariant,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.local_fire_department,
                                  color: Colors.orange,
                                  size: 24,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    l10n.fourteenDays,
                                    style: AppTypography.headlineMd(
                                      color: AppColors.onSurface,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Today's Goal Card
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l10n.todaysGoal,
                            style: AppTypography.headlineMd(
                              color: AppColors.onSurface,
                            ),
                          ),
                          Flexible(child: AppBadge(label: l10n.todaysGoalDone)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const AppProgressBar(progress: 0.75, height: 10),
                    ],
                  ),
                ),
                const SizedBox(height: 28),

                // Today's Exercises Section Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.todaysExercisesTitle,
                      style: AppTypography.headlineMd(
                        color: AppColors.onSurface,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.push(AppRoutes.playerExercises),
                      child: Text(
                        l10n.viewAll,
                        style: AppTypography.labelCaps(
                          color: AppColors.voltGreen,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Exercise Cards List
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: exercises.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final ex = exercises[index];
                    return AppCard(
                      onTap: () => context.push(
                        '${AppRoutes.exerciseDetails}?id=${ex.id}',
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              ex.isCompleted
                                  ? Icons.check_circle
                                  : Icons.play_circle_fill,
                              color: ex.isCompleted
                                  ? AppColors.voltGreen
                                  : AppColors.onSurface,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  ex.getTitle(lang),
                                  style: AppTypography.headlineMd(
                                    color: AppColors.onSurface,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    AppBadge(label: ex.getCategory(lang)),
                                    const SizedBox(width: 8),
                                    Text(
                                      '${ex.getDuration(lang)} • +${ex.xpReward} ${l10n.xpPoints}',
                                      style: AppTypography.bodyMd(
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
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
