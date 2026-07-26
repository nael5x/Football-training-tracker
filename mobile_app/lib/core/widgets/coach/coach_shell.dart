import 'package:flutter/material.dart';
import '../../../features/coach_dashboard/presentation/coach_dashboard_screen.dart';
import '../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import 'coach_bottom_navigation_bar.dart';

class CoachShell extends StatefulWidget {
  const CoachShell({super.key});

  @override
  State<CoachShell> createState() => _CoachShellState();
}

class _CoachShellState extends State<CoachShell> {
  int _currentIndex = 0;

  void _handleTabTap(int index) {
    if (index == 0) {
      setState(() {
        _currentIndex = 0;
      });
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    if (index == 1) {
      // Teams: Coming in Phase 2B dialog
      _showDialog(
        title: l10n.comingPhase2BTitle,
        content: l10n.comingPhase2BDesc(l10n.coachNavTeams),
      );
    } else if (index == 2) {
      // Programs: Coming in a later phase dialog
      _showDialog(
        title: l10n.comingLaterPhaseTitle,
        content: l10n.comingLaterPhaseDesc(l10n.coachNavPrograms),
      );
    } else if (index == 3) {
      // Reviews: Coming in a later phase dialog
      _showDialog(
        title: l10n.comingLaterPhaseTitle,
        content: l10n.comingLaterPhaseDesc(l10n.coachNavReviews),
      );
    } else if (index == 4) {
      // Profile: Profile Settings Unavailable dialog
      _showDialog(
        title: l10n.profileUnavailableTitle,
        content: l10n.profileUnavailableDesc,
      );
    }
  }

  void _showDialog({required String title, required String content}) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceContainer,
        title: Text(
          title,
          style: AppTypography.headlineMd(color: AppColors.onSurface),
        ),
        content: Text(
          content,
          style: AppTypography.bodyMd(color: AppColors.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              l10n.closeButton,
              style: AppTypography.headlineMd(color: AppColors.voltGreen),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: const CoachDashboardScreen(),
      bottomNavigationBar: CoachBottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _handleTabTap,
      ),
    );
  }
}
