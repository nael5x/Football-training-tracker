import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/app_progress_bar.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/pitch_grid_background.dart';
import '../../../repositories/mock_onboarding_repository.dart';

class OnboardingPersonalScreen extends StatefulWidget {
  const OnboardingPersonalScreen({super.key});

  @override
  State<OnboardingPersonalScreen> createState() =>
      _OnboardingPersonalScreenState();
}

class _OnboardingPersonalScreenState extends State<OnboardingPersonalScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _dobController;
  late TextEditingController _countryController;

  @override
  void initState() {
    super.initState();
    final repo = context.read<MockOnboardingRepository>();
    _nameController = TextEditingController(text: repo.profile.fullName);
    _dobController = TextEditingController(text: repo.profile.dateOfBirth);
    _countryController = TextEditingController(text: repo.profile.country);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (_formKey.currentState!.validate()) {
      context.read<MockOnboardingRepository>().updatePersonalDetails(
        fullName: _nameController.text.trim(),
        dateOfBirth: _dobController.text.trim(),
        country: _countryController.text.trim(),
      );
      context.push(AppRoutes.onboardingFootball);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: l10n.personalDetailsTitle,
        subtitle: l10n.stepIndicator('1', '5'),
        showBackButton: true,
      ),
      body: PitchGridBackground(
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: AppProgressBar(progress: 0.2),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTextField(
                          label: l10n.fullName,
                          hint: l10n.fullNameHint,
                          controller: _nameController,
                          validator: (val) =>
                              (val == null || val.trim().isEmpty)
                              ? l10n.validationRequired
                              : null,
                        ),
                        const SizedBox(height: 20),
                        AppTextField(
                          label: l10n.dateOfBirth,
                          hint: l10n.dateOfBirthHint,
                          controller: _dobController,
                          keyboardType: TextInputType.datetime,
                          validator: (val) =>
                              (val == null || val.trim().isEmpty)
                              ? l10n.validationRequired
                              : null,
                        ),
                        const SizedBox(height: 20),
                        AppTextField(
                          label: l10n.country,
                          hint: l10n.countryHint,
                          controller: _countryController,
                          validator: (val) =>
                              (val == null || val.trim().isEmpty)
                              ? l10n.validationRequired
                              : null,
                        ),
                        const SizedBox(height: 24),
                        AppButton.primary(
                          label: l10n.continueButton,
                          onPressed: _onContinue,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
