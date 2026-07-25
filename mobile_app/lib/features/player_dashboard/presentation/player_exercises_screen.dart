import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_badge.dart';
import '../../../core/widgets/app_bottom_navigation_bar.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/pitch_grid_background.dart';
import '../../../repositories/mock_exercise_repository.dart';

class PlayerExercisesScreen extends StatefulWidget {
  const PlayerExercisesScreen({super.key});

  @override
  State<PlayerExercisesScreen> createState() => _PlayerExercisesScreenState();
}

class _PlayerExercisesScreenState extends State<PlayerExercisesScreen> {
  String _selectedCategory = 'All';

  String _getCategoryLabel(String cat, AppLocalizations l10n) {
    switch (cat) {
      case 'All':
        return l10n.filterAll;
      case 'Dribbling':
        return l10n.filterDribbling;
      case 'Passing':
        return l10n.filterPassing;
      case 'Shooting':
        return l10n.filterShooting;
      case 'Fitness':
        return l10n.filterFitness;
      default:
        return cat;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final exerciseRepo = context.watch<MockExerciseRepository>();
    final lang = l10n.localeName;

    final categories = ['All', 'Dribbling', 'Passing', 'Shooting', 'Fitness'];

    final filtered = _selectedCategory == 'All'
        ? exerciseRepo.exercises
        : exerciseRepo.exercises
              .where((e) => e.category == _selectedCategory)
              .toList();

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(title: l10n.todaysExercisesTitle, showBackButton: true),
      bottomNavigationBar: const AppBottomNavigationBar(currentIndex: 1),
      body: PitchGridBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Filter Chips Row
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                child: Row(
                  children: categories.map((cat) {
                    final isSelected = _selectedCategory == cat;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(
                          _getCategoryLabel(cat, l10n),
                          style: AppTypography.labelCaps(
                            color: isSelected
                                ? AppColors.onPrimaryFixed
                                : AppColors.onSurface,
                          ),
                        ),
                        selected: isSelected,
                        selectedColor: AppColors.voltGreen,
                        backgroundColor: AppColors.surfaceContainerLow,
                        onSelected: (selected) {
                          if (selected) setState(() => _selectedCategory = cat);
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),

              // Exercises List
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(24),
                  itemCount: filtered.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final ex = filtered[index];
                    return AppCard(
                      onTap: () => context.push(
                        '${AppRoutes.exerciseDetails}?id=${ex.id}',
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppBadge(label: ex.getCategory(lang)),
                              Text(
                                ex.isCompleted
                                    ? l10n.completed
                                    : '${ex.getDuration(lang)} • +${ex.xpReward} ${l10n.xpPoints}',
                                style: AppTypography.bodyMd(
                                  color: ex.isCompleted
                                      ? AppColors.voltGreen
                                      : AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            ex.getTitle(lang),
                            style: AppTypography.headlineMd(
                              color: AppColors.onSurface,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 16),
                          AppButton.secondary(
                            label: l10n.startExercise,
                            onPressed: () => context.push(
                              '${AppRoutes.exerciseDetails}?id=${ex.id}',
                            ),
                          ),
                        ],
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
