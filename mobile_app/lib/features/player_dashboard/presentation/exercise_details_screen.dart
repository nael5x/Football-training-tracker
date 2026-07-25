import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_badge.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/pitch_grid_background.dart';
import '../../../repositories/mock_exercise_repository.dart';

class ExerciseDetailsScreen extends StatelessWidget {
  final String exerciseId;

  const ExerciseDetailsScreen({super.key, required this.exerciseId});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final exerciseRepo = context.watch<MockExerciseRepository>();
    final exercise = exerciseRepo.getById(exerciseId);

    if (exercise == null) {
      return Scaffold(
        backgroundColor: AppColors.surface,
        appBar: AppHeader(title: l10n.exerciseDetailsTitle),
        body: Center(
          child: Text(l10n.exerciseNotFound, style: AppTypography.bodyLg()),
        ),
      );
    }

    final lang = l10n.localeName;
    final title = exercise.getTitle(lang);
    final category = exercise.getCategory(lang);
    final difficulty = exercise.getDifficulty(lang);
    final duration = exercise.getDuration(lang);
    final instructions = exercise.getInstructions(lang);
    final focusAreas = exercise.getFocusAreas(lang);

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(title: l10n.exerciseDetailsTitle, showBackButton: true),
      body: PitchGridBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Badges
                      Row(
                        children: [
                          AppBadge(label: category),
                          const SizedBox(width: 8),
                          AppBadge(
                            label: difficulty,
                            backgroundColor: AppColors.surfaceContainerHigh,
                            textColor: AppColors.onSurface,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Title
                      Text(
                        title,
                        style: AppTypography.displayLgMobile(
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Quick Stats Card
                      AppCard(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                Text(
                                  l10n.duration.toUpperCase(),
                                  style: AppTypography.labelCaps(
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  duration,
                                  style: AppTypography.headlineMd(
                                    color: AppColors.voltGreen,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              width: 1,
                              height: 32,
                              color: AppColors.surfaceContainerHigh,
                            ),
                            Column(
                              children: [
                                Text(
                                  l10n.xpPoints.toUpperCase(),
                                  style: AppTypography.labelCaps(
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '+${exercise.xpReward}',
                                  style: AppTypography.headlineMd(
                                    color: AppColors.voltGreen,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Instructions Section
                      Text(
                        l10n.instructions,
                        style: AppTypography.headlineMd(
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...instructions.asMap().entries.map((entry) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: const BoxDecoration(
                                  color: AppColors.voltGreen,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    '${entry.key + 1}',
                                    style: AppTypography.labelCaps(
                                      color: AppColors.onPrimaryFixed,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  entry.value,
                                  style: AppTypography.bodyMd(
                                    color: AppColors.onSurface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                      const SizedBox(height: 28),

                      // Focus Areas Section
                      Text(
                        l10n.keyFocusAreas,
                        style: AppTypography.headlineMd(
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: focusAreas.map((area) {
                          return Chip(
                            label: Text(
                              area,
                              style: AppTypography.bodyMd(
                                color: AppColors.onSurface,
                              ),
                            ),
                            backgroundColor: AppColors.surfaceContainerLow,
                            side: const BorderSide(
                              color: AppColors.surfaceContainerHigh,
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom Begin Training Button
              Padding(
                padding: const EdgeInsets.all(24),
                child: AppButton.primary(
                  label: l10n.beginTraining,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          l10n.trainingStarted(title),
                          style: AppTypography.bodyMd(
                            color: AppColors.onPrimaryFixed,
                          ),
                        ),
                        backgroundColor: AppColors.voltGreen,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
