import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radii.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/glassmorphic_container.dart';
import '../../../core/widgets/pitch_grid_background.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: PitchGridBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              children: [
                const SizedBox(height: 16),
                Text(
                  l10n.appName.toUpperCase(),
                  style: AppTypography.displayLgMobile(
                    color: AppColors.voltGreen,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                GlassmorphicContainer(
                  padding: const EdgeInsets.all(24),
                  borderRadius: AppRadii.borderXl,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.welcomeHeadline,
                        style: AppTypography.displayLgMobile(
                          color: AppColors.onSurface,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        l10n.welcomeHeadlineHighlight,
                        style: AppTypography.displayLgMobile(
                          color: AppColors.voltGreen,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.welcomeDescription,
                        style: AppTypography.bodyMd(
                          color: AppColors.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      AppButton.primary(
                        label: l10n.signIn,
                        onPressed: () =>
                            context.push(AppRoutes.languageSelection),
                      ),
                      const SizedBox(height: 12),
                      AppButton.secondary(
                        label: l10n.createAccount,
                        onPressed: () => context.push(AppRoutes.roleSelection),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          const Expanded(
                            child: Divider(
                              color: AppColors.surfaceContainerHigh,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              l10n.orConnectVia.toUpperCase(),
                              style: AppTypography.labelCaps(
                                color: AppColors.outline,
                              ),
                            ),
                          ),
                          const Expanded(
                            child: Divider(
                              color: AppColors.surfaceContainerHigh,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: AppButton.bento(
                              label: l10n.invitationCode,
                              icon: Icons.password,
                              onPressed: () =>
                                  context.push(AppRoutes.onboardingInvitation),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: AppButton.bento(
                              label: l10n.scanQrCode,
                              icon: Icons.qr_code_scanner,
                              onPressed: () =>
                                  context.push(AppRoutes.onboardingInvitation),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
