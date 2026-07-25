import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/app_progress_bar.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/pitch_grid_background.dart';
import '../../../repositories/mock_onboarding_repository.dart';

class OnboardingInvitationScreen extends StatefulWidget {
  const OnboardingInvitationScreen({super.key});

  @override
  State<OnboardingInvitationScreen> createState() =>
      _OnboardingInvitationScreenState();
}

class _OnboardingInvitationScreenState
    extends State<OnboardingInvitationScreen> {
  late TextEditingController _codeController;

  @override
  void initState() {
    super.initState();
    final repo = context.read<MockOnboardingRepository>();
    _codeController = TextEditingController(text: repo.profile.invitationCode);
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _onContinue() {
    context.read<MockOnboardingRepository>().updateInvitationCode(
      _codeController.text.trim(),
    );
    context.push(AppRoutes.onboardingPrivacy);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: l10n.teamInvitationTitle,
        subtitle: l10n.stepIndicator('4', '5'),
        showBackButton: true,
      ),
      body: PitchGridBackground(
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: AppProgressBar(progress: 0.8),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.inviteSubtitle,
                        style: AppTypography.bodyLg(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 24),
                      AppTextField(
                        label: l10n.codeLabel,
                        hint: l10n.codeHint,
                        controller: _codeController,
                        keyboardType: TextInputType.text,
                        leading: const Icon(
                          Icons.qr_code,
                          color: AppColors.voltGreen,
                        ),
                      ),
                      const SizedBox(height: 32),
                      AppButton.primary(
                        label: l10n.continueButton,
                        onPressed: _onContinue,
                      ),
                      const SizedBox(height: 12),
                      Center(
                        child: TextButton(
                          onPressed: () =>
                              context.push(AppRoutes.onboardingPrivacy),
                          child: Text(
                            l10n.skipForNow,
                            style: AppTypography.bodyMd(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                    ],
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
