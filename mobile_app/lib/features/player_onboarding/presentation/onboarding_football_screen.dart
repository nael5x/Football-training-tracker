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
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/pitch_grid_background.dart';
import '../../../repositories/mock_onboarding_repository.dart';

class OnboardingFootballScreen extends StatefulWidget {
  const OnboardingFootballScreen({super.key});

  @override
  State<OnboardingFootballScreen> createState() =>
      _OnboardingFootballScreenState();
}

class _OnboardingFootballScreenState extends State<OnboardingFootballScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _primaryPos;
  late String _secondaryPos;
  late String _foot;
  late TextEditingController _jerseyController;

  final _positions = const [
    'Midfielder',
    'Forward',
    'Winger',
    'Defender',
    'Goalkeeper',
  ];

  @override
  void initState() {
    super.initState();
    final repo = context.read<MockOnboardingRepository>();
    _primaryPos = repo.profile.primaryPosition;
    _secondaryPos = repo.profile.secondaryPosition;
    _foot = repo.profile.preferredFoot;
    _jerseyController = TextEditingController(
      text: repo.profile.jerseyNumber.toString(),
    );
  }

  @override
  void dispose() {
    _jerseyController.dispose();
    super.dispose();
  }

  String _getPositionLabel(String pos, AppLocalizations l10n) {
    switch (pos) {
      case 'Midfielder':
        return l10n.posMidfielder;
      case 'Forward':
        return l10n.posForward;
      case 'Winger':
        return l10n.posWinger;
      case 'Defender':
        return l10n.posDefender;
      case 'Goalkeeper':
        return l10n.posGoalkeeper;
      default:
        return pos;
    }
  }

  void _onContinue() {
    if (_formKey.currentState!.validate()) {
      final jerseyNum = int.tryParse(_jerseyController.text.trim()) ?? 10;
      context.read<MockOnboardingRepository>().updateFootballProfile(
        primaryPosition: _primaryPos,
        secondaryPosition: _secondaryPos,
        preferredFoot: _foot,
        jerseyNumber: jerseyNum,
      );
      context.push(AppRoutes.onboardingPhysical);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: l10n.footballProfileTitle,
        subtitle: l10n.stepIndicator('2', '5'),
        showBackButton: true,
        showLanguageSelector: false,
      ),
      body: PitchGridBackground(
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: AppProgressBar(progress: 0.4),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Primary Position
                        Text(
                          l10n.primaryPosition.toUpperCase(),
                          style: AppTypography.labelCaps(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _positions.map((pos) {
                            final isSelected = _primaryPos == pos;
                            return ChoiceChip(
                              label: Text(
                                _getPositionLabel(pos, l10n),
                                style: AppTypography.bodyMd(
                                  color: isSelected
                                      ? AppColors.onPrimaryFixed
                                      : AppColors.onSurface,
                                ),
                              ),
                              selected: isSelected,
                              selectedColor: AppColors.voltGreen,
                              backgroundColor: AppColors.surfaceContainerLow,
                              onSelected: (selected) {
                                if (selected) {
                                  setState(() => _primaryPos = pos);
                                }
                              },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),

                        // Secondary Position
                        Text(
                          l10n.secondaryPosition.toUpperCase(),
                          style: AppTypography.labelCaps(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _positions.map((pos) {
                            final isSelected = _secondaryPos == pos;
                            return ChoiceChip(
                              label: Text(
                                _getPositionLabel(pos, l10n),
                                style: AppTypography.bodyMd(
                                  color: isSelected
                                      ? AppColors.onPrimaryFixed
                                      : AppColors.onSurface,
                                ),
                              ),
                              selected: isSelected,
                              selectedColor: AppColors.voltGreen,
                              backgroundColor: AppColors.surfaceContainerLow,
                              onSelected: (selected) {
                                if (selected) {
                                  setState(() => _secondaryPos = pos);
                                }
                              },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),

                        // Preferred Foot
                        Text(
                          l10n.preferredFoot.toUpperCase(),
                          style: AppTypography.labelCaps(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: AppCard(
                                isSelected: _foot == 'Right',
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 12,
                                ),
                                onTap: () => setState(() => _foot = 'Right'),
                                child: Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      l10n.footRight,
                                      style: AppTypography.headlineMd(
                                        color: _foot == 'Right'
                                            ? AppColors.voltGreen
                                            : AppColors.onSurface,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: AppCard(
                                isSelected: _foot == 'Left',
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 12,
                                ),
                                onTap: () => setState(() => _foot = 'Left'),
                                child: Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      l10n.footLeft,
                                      style: AppTypography.headlineMd(
                                        color: _foot == 'Left'
                                            ? AppColors.voltGreen
                                            : AppColors.onSurface,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: AppCard(
                                isSelected: _foot == 'Both',
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 12,
                                ),
                                onTap: () => setState(() => _foot = 'Both'),
                                child: Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      l10n.footBoth,
                                      style: AppTypography.headlineMd(
                                        color: _foot == 'Both'
                                            ? AppColors.voltGreen
                                            : AppColors.onSurface,
                                      ),
                                      maxLines: 1,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Jersey Number
                        AppTextField(
                          label: l10n.jerseyNumber,
                          hint: '10',
                          controller: _jerseyController,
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
