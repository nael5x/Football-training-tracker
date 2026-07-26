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
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/pitch_grid_background.dart';
import '../../../models/coach/coach_affiliation.dart';
import '../../../repositories/coach/mock_coach_profile_repository.dart';

class CoachAffiliationSetupScreen extends StatefulWidget {
  const CoachAffiliationSetupScreen({super.key});

  @override
  State<CoachAffiliationSetupScreen> createState() =>
      _CoachAffiliationSetupScreenState();
}

class _CoachAffiliationSetupScreenState
    extends State<CoachAffiliationSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  CoachAffiliationType _selectedType = CoachAffiliationType.organization;

  late TextEditingController _codeController;
  late TextEditingController _roleController;
  late TextEditingController _brandNameController;
  late TextEditingController _locationController;
  late TextEditingController _ageGroupsController;
  late TextEditingController _capacityController;
  late TextEditingController _firstGroupController;

  @override
  void initState() {
    super.initState();
    final affiliation = context
        .read<MockCoachProfileRepository>()
        .profile
        ?.affiliation;

    if (affiliation != null) {
      _selectedType = affiliation.type;
    }

    _codeController = TextEditingController(
      text: affiliation?.invitationCode ?? 'METRO-2026',
    );
    _roleController = TextEditingController(
      text: affiliation?.roleTitle ?? 'Head Youth Coach',
    );
    _brandNameController = TextEditingController(
      text: affiliation?.profileName ?? 'NextGen Elite Training',
    );
    _locationController = TextEditingController(
      text: affiliation?.trainingLocation ?? 'St. George Park Pitch B',
    );
    _ageGroupsController = TextEditingController(
      text: (affiliation?.targetAgeGroups ?? ['U15', 'U17', 'U19']).join(', '),
    );
    final initialCapacity = (affiliation?.playerCapacity ?? 0) > 0
        ? affiliation!.playerCapacity
        : 20;
    _capacityController = TextEditingController(
      text: initialCapacity.toString(),
    );
    _firstGroupController = TextEditingController(
      text: affiliation?.firstGroupInfo ?? 'U17 Elite Passing Squad',
    );
  }

  @override
  void dispose() {
    _codeController.dispose();
    _roleController.dispose();
    _brandNameController.dispose();
    _locationController.dispose();
    _ageGroupsController.dispose();
    _capacityController.dispose();
    _firstGroupController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final affiliation = CoachAffiliation(
      type: _selectedType,
      invitationCode: _selectedType == CoachAffiliationType.organization
          ? _codeController.text.trim()
          : null,
      organizationName: _selectedType == CoachAffiliationType.organization
          ? 'Metropolitan Youth FC'
          : null,
      roleTitle: _selectedType == CoachAffiliationType.organization
          ? _roleController.text.trim()
          : null,
      profileName: _selectedType == CoachAffiliationType.independent
          ? _brandNameController.text.trim()
          : null,
      trainingLocation: _selectedType == CoachAffiliationType.independent
          ? _locationController.text.trim()
          : null,
      targetAgeGroups: _selectedType == CoachAffiliationType.independent
          ? _ageGroupsController.text
                .split(',')
                .map((s) => s.trim())
                .where((s) => s.isNotEmpty)
                .toList()
          : [],
      playerCapacity: _selectedType == CoachAffiliationType.independent
          ? (int.tryParse(_capacityController.text.trim()) ?? 20)
          : 0,
      firstGroupInfo: _selectedType == CoachAffiliationType.independent
          ? _firstGroupController.text.trim()
          : null,
    );

    context.read<MockCoachProfileRepository>().saveAffiliationSetup(
      affiliation,
    );
    context.push(AppRoutes.coachTeamSetup);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: l10n.coachAffiliationSetupTitle,
        subtitle: l10n.stepIndicator(2, 3),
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
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: _AffiliationTypeCard(
                            title: l10n.organizationCoach,
                            description: l10n.organizationCoachDesc,
                            icon: Icons.corporate_fare,
                            isSelected:
                                _selectedType ==
                                CoachAffiliationType.organization,
                            onTap: () => setState(
                              () => _selectedType =
                                  CoachAffiliationType.organization,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _AffiliationTypeCard(
                            title: l10n.independentCoach,
                            description: l10n.independentCoachDesc,
                            icon: Icons.person_outline,
                            isSelected:
                                _selectedType ==
                                CoachAffiliationType.independent,
                            onTap: () => setState(
                              () => _selectedType =
                                  CoachAffiliationType.independent,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  if (_selectedType == CoachAffiliationType.organization) ...[
                    AppTextField(
                      controller: _codeController,
                      label: l10n.invitationCodeOrg,
                      hint: l10n.invitationCodeOrgHint,
                      validator: (val) => (val == null || val.trim().isEmpty)
                          ? l10n.validationRequired
                          : null,
                    ),
                    const SizedBox(height: 16),
                    AppCard(
                      child: Row(
                        children: [
                          const Icon(
                            Icons.qr_code_2,
                            size: 40,
                            color: AppColors.voltGreen,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              l10n.qrPlaceholder,
                              style: AppTypography.headlineMd(
                                color: AppColors.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.organizationPreview,
                            style: AppTypography.labelCaps(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: const BoxDecoration(
                                  color: AppColors.surfaceContainerHigh,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.shield,
                                  color: AppColors.voltGreen,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Metropolitan Youth FC',
                                      style: AppTypography.headlineMd(
                                        color: AppColors.onSurface,
                                      ),
                                    ),
                                    Text(
                                      'Official Football Academy • Verified',
                                      style: AppTypography.labelCaps(
                                        color: AppColors.voltGreen,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _roleController,
                      label: l10n.roleConfirmation,
                      hint: l10n.roleConfirmationHint,
                      validator: (val) => (val == null || val.trim().isEmpty)
                          ? l10n.validationRequired
                          : null,
                    ),
                  ] else ...[
                    AppTextField(
                      controller: _brandNameController,
                      label: l10n.coachingProfileName,
                      hint: l10n.coachingProfileNameHint,
                      validator: (val) => (val == null || val.trim().isEmpty)
                          ? l10n.validationRequired
                          : null,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _locationController,
                      label: l10n.trainingLocation,
                      hint: l10n.trainingLocationHint,
                      validator: (val) => (val == null || val.trim().isEmpty)
                          ? l10n.validationRequired
                          : null,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _ageGroupsController,
                      label: l10n.targetAgeGroups,
                      hint: l10n.targetAgeGroupsHint,
                      validator: (val) => (val == null || val.trim().isEmpty)
                          ? l10n.validationRequired
                          : null,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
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
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _firstGroupController,
                      label: l10n.firstGroupInfo,
                      hint: l10n.firstGroupInfoHint,
                      validator: (val) => (val == null || val.trim().isEmpty)
                          ? l10n.validationRequired
                          : null,
                    ),
                  ],

                  const SizedBox(height: 32),
                  AppButton.primary(
                    label: l10n.saveAndContinue,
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

class _AffiliationTypeCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _AffiliationTypeCard({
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
      child: Column(
        children: [
          Icon(
            icon,
            size: 32,
            color: isSelected
                ? AppColors.voltGreen
                : AppColors.onSurfaceVariant,
          ),
          const SizedBox(height: 8),
          Text(
            title.replaceFirst(' ', '\n'),
            textAlign: TextAlign.center,
            style: AppTypography.headlineMd(
              color: isSelected ? AppColors.voltGreen : AppColors.onSurface,
            ).copyWith(height: 1.1),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            textAlign: TextAlign.center,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.labelCaps(color: AppColors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
