import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_badge.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/pitch_grid_background.dart';
import '../../../models/coach/coach_affiliation.dart';
import '../../../repositories/coach/mock_coach_notification_repository.dart';
import '../../../repositories/coach/mock_coach_profile_repository.dart';
import '../../../repositories/coach/mock_coach_team_repository.dart';

class CoachDashboardScreen extends StatelessWidget {
  const CoachDashboardScreen({super.key});

  void _showQuickActionPlaceholder(BuildContext context, String actionName) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceContainer,
        title: Text(
          l10n.featurePlaceholderTitle,
          style: AppTypography.headlineMd(color: AppColors.onSurface),
        ),
        content: Text(
          l10n.featurePlaceholderDesc(actionName),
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
    final l10n = AppLocalizations.of(context)!;
    final profileRepo = context.watch<MockCoachProfileRepository>();
    final teamRepo = context.watch<MockCoachTeamRepository>();
    final notifRepo = context.watch<MockCoachNotificationRepository>();

    final coachName = profileRepo.profile?.fullName ?? 'Alex Vance';
    final affiliation = profileRepo.profile?.affiliation;
    final isOrg = affiliation?.type == CoachAffiliationType.organization;
    final orgName = isOrg
        ? (affiliation?.organizationName ?? 'Metropolitan Youth FC')
        : (affiliation?.profileName ?? 'Independent Coaching');

    final teamsCount = teamRepo.teams.length;
    final activePlayersCount = teamRepo.totalActivePlayers;
    final unreadNotifsCount = notifRepo.unreadCount;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: PitchGridBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.coachGreeting(coachName),
                            style: AppTypography.headlineMd(
                              color: AppColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                isOrg ? l10n.orgLabel : l10n.independentLabel,
                                style: AppTypography.labelCaps(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(width: 6),
                              AppBadge(
                                label: orgName,
                                backgroundColor: AppColors.voltGreen,
                                textColor: AppColors.surface,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () => context.push(AppRoutes.coachNotifications),
                      borderRadius: BorderRadius.circular(24),
                      child: Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              color: AppColors.surfaceContainerHigh,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.notifications_outlined,
                              color: AppColors.onSurface,
                              size: 24,
                            ),
                          ),
                          if (unreadNotifsCount > 0)
                            Positioned(
                              top: 2,
                              right: 2,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: AppColors.error,
                                  shape: BoxShape.circle,
                                ),
                                constraints: const BoxConstraints(
                                  minWidth: 16,
                                  minHeight: 16,
                                ),
                                child: Text(
                                  '$unreadNotifsCount',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: _MetricCard(
                        title: l10n.assignedTeams,
                        value: '$teamsCount',
                        icon: Icons.groups,
                        accentColor: AppColors.voltGreen,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _MetricCard(
                        title: l10n.activePlayers,
                        value: '$activePlayersCount',
                        icon: Icons.person_outline,
                        accentColor: Colors.cyanAccent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _MetricCard(
                        title: l10n.pendingExercises,
                        value: '8',
                        icon: Icons.assignment_outlined,
                        accentColor: Colors.amberAccent,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _MetricCard(
                        title: l10n.overduePlayers,
                        value: '3',
                        icon: Icons.warning_amber_rounded,
                        accentColor: AppColors.error,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                AppCard(
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.error.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.medical_services_outlined,
                          color: AppColors.error,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.healthAlerts,
                              style: AppTypography.headlineMd(
                                color: AppColors.onSurface,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.dashboardMockHealthMsg,
                              style: AppTypography.labelCaps(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                AppCard(
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.voltGreen.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.analytics_outlined,
                          color: AppColors.voltGreen,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.aiReviewsPending,
                              style: AppTypography.headlineMd(
                                color: AppColors.onSurface,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.dashboardMockAiReviewsMsg,
                              style: AppTypography.labelCaps(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      AppBadge(
                        label: l10n.badgePending('1'),
                        backgroundColor: AppColors.voltGreen,
                        textColor: AppColors.surface,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                Text(
                  l10n.todaysTasks,
                  style: AppTypography.headlineMd(color: AppColors.onSurface),
                ),
                const SizedBox(height: 12),
                AppCard(
                  child: Column(
                    children: [
                      _TaskTile(
                        time: '09:00',
                        title: l10n.dashboardMockTask1Title,
                        subtitle: l10n.dashboardMockTask1Subtitle,
                      ),
                      const Divider(color: AppColors.surfaceContainerHigh),
                      _TaskTile(
                        time: '14:00',
                        title: l10n.dashboardMockTask2Title,
                        subtitle: l10n.dashboardMockTask2Subtitle,
                      ),
                      const Divider(color: AppColors.surfaceContainerHigh),
                      _TaskTile(
                        time: '16:30',
                        title: l10n.dashboardMockTask3Title,
                        subtitle: l10n.dashboardMockTask3Subtitle,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                Text(
                  l10n.upcomingFieldTraining,
                  style: AppTypography.headlineMd(color: AppColors.onSurface),
                ),
                const SizedBox(height: 12),
                AppCard(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.sports_soccer,
                        color: AppColors.voltGreen,
                        size: 32,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.dashboardMockUpcomingTime,
                              style: AppTypography.labelCaps(
                                color: AppColors.voltGreen,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.dashboardMockUpcomingTitle,
                              style: AppTypography.headlineMd(
                                color: AppColors.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                Text(
                  l10n.quickActions,
                  style: AppTypography.headlineMd(color: AppColors.onSurface),
                ),
                const SizedBox(height: 12),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2.2,
                  children: [
                    _QuickActionTile(
                      label: l10n.qaAssignExercise,
                      icon: Icons.add_task,
                      onTap: () => _showQuickActionPlaceholder(
                        context,
                        l10n.qaAssignExercise,
                      ),
                    ),
                    _QuickActionTile(
                      label: l10n.qaCreateProgram,
                      icon: Icons.post_add,
                      onTap: () => _showQuickActionPlaceholder(
                        context,
                        l10n.qaCreateProgram,
                      ),
                    ),
                    _QuickActionTile(
                      label: l10n.qaReviewAi,
                      icon: Icons.video_camera_front_outlined,
                      onTap: () =>
                          _showQuickActionPlaceholder(context, l10n.qaReviewAi),
                    ),
                    _QuickActionTile(
                      label: l10n.qaInvitePlayer,
                      icon: Icons.person_add_alt_1,
                      onTap: () => _showQuickActionPlaceholder(
                        context,
                        l10n.qaInvitePlayer,
                      ),
                    ),
                    _QuickActionTile(
                      label: l10n.qaNewAnnouncement,
                      icon: Icons.campaign_outlined,
                      onTap: () => _showQuickActionPlaceholder(
                        context,
                        l10n.qaNewAnnouncement,
                      ),
                    ),
                    _QuickActionTile(
                      label: l10n.qaTeamRoster,
                      icon: Icons.format_list_bulleted,
                      onTap: () => _showQuickActionPlaceholder(
                        context,
                        l10n.qaTeamRoster,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color accentColor;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Icon(icon, color: accentColor, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: AppTypography.displayLgMobile(
                    color: AppColors.onSurface,
                  ),
                ),
                Text(
                  title,
                  style: AppTypography.labelCaps(
                    color: AppColors.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskTile extends StatelessWidget {
  final String time;
  final String title;
  final String subtitle;

  const _TaskTile({
    required this.time,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              time,
              style: AppTypography.labelCaps(color: AppColors.voltGreen),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.headlineMd(color: AppColors.onSurface),
                ),
                Text(
                  subtitle,
                  style: AppTypography.labelCaps(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.voltGreen),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: AppTypography.labelCaps(color: AppColors.onSurface),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
