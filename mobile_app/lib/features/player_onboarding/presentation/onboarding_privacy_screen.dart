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
import '../../../core/widgets/app_progress_bar.dart';
import '../../../core/widgets/pitch_grid_background.dart';
import '../../../repositories/mock_onboarding_repository.dart';

class OnboardingPrivacyScreen extends StatefulWidget {
  const OnboardingPrivacyScreen({super.key});

  @override
  State<OnboardingPrivacyScreen> createState() =>
      _OnboardingPrivacyScreenState();
}

class _OnboardingPrivacyScreenState extends State<OnboardingPrivacyScreen> {
  late bool _shareVideo;
  late bool _showLeaderboard;

  @override
  void initState() {
    super.initState();
    final repo = context.read<MockOnboardingRepository>();
    _shareVideo = repo.profile.shareVideoAnalytics;
    _showLeaderboard = repo.profile.showPublicLeaderboard;
  }

  void _onComplete() {
    context.read<MockOnboardingRepository>().updatePrivacySettings(
      shareVideoAnalytics: _shareVideo,
      showPublicLeaderboard: _showLeaderboard,
    );
    context.go(AppRoutes.playerDashboard);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: l10n.privacyDataTitle,
        subtitle: l10n.stepIndicator('5', '5'),
        showBackButton: true,
      ),
      body: PitchGridBackground(
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: AppProgressBar(progress: 1.0),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      AppCard(
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.shareVideoAnalytics,
                                    style: AppTypography.headlineMd(
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    l10n.shareVideoDesc,
                                    style: AppTypography.bodyMd(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Switch(
                              value: _shareVideo,
                              activeThumbColor: AppColors.voltGreen,
                              activeTrackColor: AppColors.onPrimaryFixedVariant,
                              onChanged: (val) =>
                                  setState(() => _shareVideo = val),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      AppCard(
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.publicLeaderboard,
                                    style: AppTypography.headlineMd(
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    l10n.publicLeaderboardDesc,
                                    style: AppTypography.bodyMd(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Switch(
                              value: _showLeaderboard,
                              activeThumbColor: AppColors.voltGreen,
                              activeTrackColor: AppColors.onPrimaryFixedVariant,
                              onChanged: (val) =>
                                  setState(() => _showLeaderboard = val),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      AppButton.primary(
                        label: l10n.completeOnboarding,
                        onPressed: _onComplete,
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
