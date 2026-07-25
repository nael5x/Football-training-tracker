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

class OnboardingPhysicalScreen extends StatefulWidget {
  const OnboardingPhysicalScreen({super.key});

  @override
  State<OnboardingPhysicalScreen> createState() =>
      _OnboardingPhysicalScreenState();
}

class _OnboardingPhysicalScreenState extends State<OnboardingPhysicalScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _heightController;
  late TextEditingController _weightController;
  late TextEditingController _wingspanController;

  @override
  void initState() {
    super.initState();
    final repo = context.read<MockOnboardingRepository>();
    _heightController = TextEditingController(
      text: repo.profile.heightCm.toStringAsFixed(0),
    );
    _weightController = TextEditingController(
      text: repo.profile.weightKg.toStringAsFixed(0),
    );
    _wingspanController = TextEditingController(
      text: repo.profile.wingspanCm.toStringAsFixed(0),
    );
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    _wingspanController.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (_formKey.currentState!.validate()) {
      final h = double.tryParse(_heightController.text.trim()) ?? 178.0;
      final w = double.tryParse(_weightController.text.trim()) ?? 72.0;
      final ws = double.tryParse(_wingspanController.text.trim()) ?? 180.0;

      context.read<MockOnboardingRepository>().updatePhysicalAttributes(
        heightCm: h,
        weightKg: w,
        wingspanCm: ws,
      );
      context.push(AppRoutes.onboardingInvitation);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: l10n.physicalAttributesTitle,
        subtitle: l10n.stepIndicator('3', '5'),
        showBackButton: true,
      ),
      body: PitchGridBackground(
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: AppProgressBar(progress: 0.6),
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
                          label: l10n.heightCm,
                          hint: '178',
                          controller: _heightController,
                          keyboardType: TextInputType.number,
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return l10n.validationRequired;
                            }
                            if (double.tryParse(val.trim()) == null) {
                              return l10n.validationNumber;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        AppTextField(
                          label: l10n.weightKg,
                          hint: '72',
                          controller: _weightController,
                          keyboardType: TextInputType.number,
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return l10n.validationRequired;
                            }
                            if (double.tryParse(val.trim()) == null) {
                              return l10n.validationNumber;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        AppTextField(
                          label: l10n.wingspanCm,
                          hint: '180',
                          controller: _wingspanController,
                          keyboardType: TextInputType.number,
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return l10n.validationRequired;
                            }
                            if (double.tryParse(val.trim()) == null) {
                              return l10n.validationNumber;
                            }
                            return null;
                          },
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
