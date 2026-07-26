import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/pitch_grid_background.dart';
import '../../../models/coach/team.dart';
import '../../../repositories/coach/mock_coach_team_repository.dart';

class CoachTeamSetupScreen extends StatefulWidget {
  const CoachTeamSetupScreen({super.key});

  @override
  State<CoachTeamSetupScreen> createState() => _CoachTeamSetupScreenState();
}

class _CoachTeamSetupScreenState extends State<CoachTeamSetupScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _ageGroupController;
  late TextEditingController _categoryController;
  late TextEditingController _levelController;
  late TextEditingController _objectiveController;
  late TextEditingController _capacityController;
  late TextEditingController _seasonController;

  @override
  void initState() {
    super.initState();
    final primaryTeam = context.read<MockCoachTeamRepository>().primaryTeam;

    _nameController = TextEditingController(
      text: primaryTeam?.name ?? 'Metropolitan U17 Academy',
    );
    _ageGroupController = TextEditingController(
      text: primaryTeam?.ageGroup ?? 'U17',
    );
    _categoryController = TextEditingController(
      text: primaryTeam?.category ?? 'Academy Youth',
    );
    _levelController = TextEditingController(
      text: primaryTeam?.trainingLevel ?? 'Elite / Advanced',
    );
    _objectiveController = TextEditingController(
      text: primaryTeam?.mainObjective ?? 'High Pressing & Ball Circulation',
    );
    _capacityController = TextEditingController(
      text: (primaryTeam?.capacity ?? 22).toString(),
    );
    _seasonController = TextEditingController(
      text: primaryTeam?.season ?? '2025/2026',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageGroupController.dispose();
    _categoryController.dispose();
    _levelController.dispose();
    _objectiveController.dispose();
    _capacityController.dispose();
    _seasonController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final newTeam = Team(
      id: 'team-${DateTime.now().millisecondsSinceEpoch}',
      name: _nameController.text.trim(),
      ageGroup: _ageGroupController.text.trim(),
      category: _categoryController.text.trim(),
      trainingLevel: _levelController.text.trim(),
      mainObjective: _objectiveController.text.trim(),
      capacity: int.tryParse(_capacityController.text.trim()) ?? 22,
      activePlayerCount: 18,
      season: _seasonController.text.trim(),
    );

    context.read<MockCoachTeamRepository>().addTeam(newTeam);
    context.go(AppRoutes.coachDashboard);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: l10n.coachTeamSetupTitle,
        subtitle: l10n.stepIndicator(3, 3),
        showBackButton: true,
      ),
      body: PitchGridBackground(
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppTextField(
                    controller: _nameController,
                    label: l10n.teamNameLabel,
                    hint: l10n.teamNameHint,
                    validator: (val) => (val == null || val.trim().isEmpty)
                        ? l10n.validationRequired
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _ageGroupController,
                          label: l10n.ageGroupLabel,
                          hint: l10n.ageGroupHint,
                          validator: (val) =>
                              (val == null || val.trim().isEmpty)
                              ? l10n.validationRequired
                              : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _categoryController,
                          label: l10n.categoryLabel,
                          hint: l10n.categoryHint,
                          validator: (val) =>
                              (val == null || val.trim().isEmpty)
                              ? l10n.validationRequired
                              : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _levelController,
                    label: l10n.trainingLevelLabel,
                    hint: l10n.trainingLevelHint,
                    validator: (val) => (val == null || val.trim().isEmpty)
                        ? l10n.validationRequired
                        : null,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _objectiveController,
                    label: l10n.mainObjectiveLabel,
                    hint: l10n.mainObjectiveHint,
                    validator: (val) => (val == null || val.trim().isEmpty)
                        ? l10n.validationRequired
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _capacityController,
                          label: l10n.playerCapacity,
                          hint: l10n.playerCapacityHint,
                          keyboardType: TextInputType.number,
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return l10n.validationRequired;
                            }
                            final capacity = int.tryParse(val.trim());
                            if (capacity == null || capacity <= 0) {
                              return l10n.validationPositiveNumber;
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _seasonController,
                          label: l10n.seasonLabel,
                          hint: l10n.seasonHint,
                          validator: (val) =>
                              (val == null || val.trim().isEmpty)
                              ? l10n.validationRequired
                              : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  AppButton.primary(
                    label: l10n.completeOnboarding,
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
