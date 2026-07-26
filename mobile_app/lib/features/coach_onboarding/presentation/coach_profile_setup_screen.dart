import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/pitch_grid_background.dart';
import '../../../repositories/coach/mock_coach_profile_repository.dart';

class CoachProfileSetupScreen extends StatefulWidget {
  const CoachProfileSetupScreen({super.key});

  @override
  State<CoachProfileSetupScreen> createState() =>
      _CoachProfileSetupScreenState();
}

class _CoachProfileSetupScreenState extends State<CoachProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isInitialized = false;

  late TextEditingController _fullNameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _countryController;
  late TextEditingController _cityController;
  late TextEditingController _experienceController;
  late TextEditingController _licensesController;
  late TextEditingController _specializationController;
  late TextEditingController _bioController;
  String _preferredLanguage = 'English';

  @override
  void initState() {
    super.initState();
    final profile = context.read<MockCoachProfileRepository>().profile;

    _fullNameController = TextEditingController(text: profile?.fullName ?? '');
    _phoneController = TextEditingController(text: profile?.phone ?? '');
    _emailController = TextEditingController(text: profile?.email ?? '');
    _countryController = TextEditingController(
      text: profile?.country ?? 'United Kingdom',
    );
    _cityController = TextEditingController(text: profile?.city ?? 'London');
    _experienceController = TextEditingController(
      text: (profile?.experienceYears ?? 8).toString(),
    );
    _licensesController = TextEditingController(
      text: (profile?.licenses ?? ['UEFA A']).join(', '),
    );
    _specializationController = TextEditingController();
    _bioController = TextEditingController();
    _preferredLanguage = profile?.preferredLanguage ?? 'English';
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      final profile = context.read<MockCoachProfileRepository>().profile;
      final languageCode = Localizations.localeOf(context).languageCode;

      _specializationController.text =
          profile?.getSpecialization(languageCode) ??
          'Tactical & Midfield Development';
      _bioController.text = profile?.getBio(languageCode) ?? '';
      _isInitialized = true;
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _countryController.dispose();
    _cityController.dispose();
    _experienceController.dispose();
    _licensesController.dispose();
    _specializationController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final repo = context.read<MockCoachProfileRepository>();
    repo.saveProfileSetup(
      fullName: _fullNameController.text.trim(),
      phone: _phoneController.text.trim(),
      email: _emailController.text.trim(),
      country: _countryController.text.trim(),
      city: _cityController.text.trim(),
      preferredLanguage: _preferredLanguage,
      experienceYears: int.tryParse(_experienceController.text.trim()) ?? 0,
      licenses: _licensesController.text
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList(),
      specialization: _specializationController.text.trim(),
      bio: _bioController.text.trim(),
    );

    context.push(AppRoutes.coachAffiliationSetup);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: l10n.coachProfileSetupTitle,
        subtitle: l10n.stepIndicator(1, 3),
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
                  Center(
                    child: Stack(
                      children: [
                        Container(
                          width: 96,
                          height: 96,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerHigh,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.voltGreen,
                              width: 2.0,
                            ),
                          ),
                          child: const Icon(
                            Icons.sports_soccer,
                            size: 48,
                            color: AppColors.voltGreen,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              color: AppColors.voltGreen,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: AppColors.onSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.profilePhotoPlaceholder,
                    textAlign: TextAlign.center,
                    style: AppTypography.labelCaps(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 24),
                  AppTextField(
                    controller: _fullNameController,
                    label: l10n.fullName,
                    hint: l10n.fullNameHint,
                    validator: (val) => (val == null || val.trim().isEmpty)
                        ? l10n.validationRequired
                        : null,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _phoneController,
                    label: l10n.phoneLabel,
                    hint: l10n.phoneHint,
                    keyboardType: TextInputType.phone,
                    textDirection: TextDirection.ltr,
                    validator: (val) => (val == null || val.trim().isEmpty)
                        ? l10n.validationRequired
                        : null,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _emailController,
                    label: l10n.emailLabel,
                    hint: l10n.emailHint,
                    keyboardType: TextInputType.emailAddress,
                    validator: (val) => (val == null || val.trim().isEmpty)
                        ? l10n.validationRequired
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _countryController,
                          label: l10n.country,
                          hint: l10n.countryHint,
                          validator: (val) =>
                              (val == null || val.trim().isEmpty)
                              ? l10n.validationRequired
                              : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _cityController,
                          label: l10n.cityLabel,
                          hint: l10n.cityHint,
                          validator: (val) =>
                              (val == null || val.trim().isEmpty)
                              ? l10n.validationRequired
                              : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.preferredLanguageLabel,
                        style: AppTypography.labelCaps(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.outlineVariant),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _preferredLanguage,
                            isExpanded: true,
                            dropdownColor: AppColors.surfaceContainer,
                            style: AppTypography.bodyMd(
                              color: AppColors.onSurface,
                            ),
                            items: const [
                              DropdownMenuItem(
                                value: 'English',
                                child: Text('English'),
                              ),
                              DropdownMenuItem(
                                value: 'Arabic',
                                child: Text('العربية (Arabic)'),
                              ),
                              DropdownMenuItem(
                                value: 'Turkish',
                                child: Text('Türkçe (Turkish)'),
                              ),
                            ],
                            onChanged: (val) {
                              if (val != null) {
                                setState(() => _preferredLanguage = val);
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _experienceController,
                    label: l10n.experienceYearsLabel,
                    hint: l10n.experienceYearsHint,
                    keyboardType: TextInputType.number,
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) {
                        return l10n.validationRequired;
                      }
                      if (int.tryParse(val.trim()) == null) {
                        return l10n.validationNumber;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _licensesController,
                    label: l10n.licensesLabel,
                    hint: l10n.licensesHint,
                    validator: (val) => (val == null || val.trim().isEmpty)
                        ? l10n.validationRequired
                        : null,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _specializationController,
                    label: l10n.specializationLabel,
                    hint: l10n.specializationHint,
                    validator: (val) => (val == null || val.trim().isEmpty)
                        ? l10n.validationRequired
                        : null,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _bioController,
                    label: l10n.bioLabel,
                    hint: l10n.bioHint,
                    maxLines: 3,
                    validator: (val) => (val == null || val.trim().isEmpty)
                        ? l10n.validationRequired
                        : null,
                  ),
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
