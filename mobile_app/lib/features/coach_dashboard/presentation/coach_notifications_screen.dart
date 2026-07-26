import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_badge.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/pitch_grid_background.dart';
import '../../../models/coach/coach_notification.dart';
import '../../../repositories/coach/mock_coach_notification_repository.dart';

class CoachNotificationsScreen extends StatefulWidget {
  const CoachNotificationsScreen({super.key});

  @override
  State<CoachNotificationsScreen> createState() =>
      _CoachNotificationsScreenState();
}

class _CoachNotificationsScreenState extends State<CoachNotificationsScreen> {
  String _selectedFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final notifRepo = context.watch<MockCoachNotificationRepository>();
    final notifications = notifRepo.getFiltered(_selectedFilter);

    final filters = [
      _FilterData(key: 'all', label: l10n.filterAllNotifs),
      _FilterData(key: 'unread', label: l10n.filterUnreadNotifs),
      _FilterData(key: 'urgent', label: l10n.filterUrgentNotifs),
      _FilterData(key: 'submissions', label: l10n.filterSubmissionsNotifs),
      _FilterData(key: 'ai_reviews', label: l10n.filterAiReviewsNotifs),
    ];

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppHeader(
        title: l10n.notificationsTitle,
        subtitle:
            '${notifRepo.unreadCount} ${l10n.filterUnreadNotifs.toLowerCase()}',
        showBackButton: true,
        action: TextButton(
          onPressed: () => notifRepo.markAllAsRead(),
          child: Text(
            l10n.markAllRead,
            style: AppTypography.labelCaps(color: AppColors.voltGreen),
          ),
        ),
      ),
      body: PitchGridBackground(
        child: SafeArea(
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 12.0,
                ),
                child: Row(
                  children: filters.map((f) {
                    final isSelected = _selectedFilter == f.key;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: FilterChip(
                        selected: isSelected,
                        label: Text(
                          f.label,
                          style: AppTypography.labelCaps(
                            color: isSelected
                                ? Colors.black
                                : AppColors.onSurface,
                          ),
                        ),
                        selectedColor: AppColors.voltGreen,
                        backgroundColor: AppColors.surfaceContainerHigh,
                        onSelected: (_) {
                          setState(() => _selectedFilter = f.key);
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),

              Expanded(
                child: notifications.isEmpty
                    ? Center(
                        child: Text(
                          l10n.noNotifications,
                          style: AppTypography.bodyMd(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(20.0),
                        itemCount: notifications.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final item = notifications[index];
                          return _NotificationTile(
                            notification: item,
                            onTap: () => notifRepo.markAsRead(item.id),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterData {
  final String key;
  final String label;

  const _FilterData({required this.key, required this.label});
}

class _NotificationTile extends StatelessWidget {
  final CoachNotification notification;
  final VoidCallback onTap;

  const _NotificationTile({required this.notification, required this.onTap});

  IconData _getIcon() {
    switch (notification.type) {
      case CoachNotificationType.playerPainAlert:
        return Icons.medical_services_outlined;
      case CoachNotificationType.aiReviewRequired:
        return Icons.analytics_outlined;
      case CoachNotificationType.exerciseCompleted:
        return Icons.check_circle_outline;
      case CoachNotificationType.deadlineMissed:
        return Icons.warning_amber_rounded;
      case CoachNotificationType.invitationAccepted:
        return Icons.person_add_alt_1;
      case CoachNotificationType.teamAnnouncement:
        return Icons.campaign_outlined;
    }
  }

  Color _getIconColor() {
    switch (notification.type) {
      case CoachNotificationType.playerPainAlert:
      case CoachNotificationType.deadlineMissed:
        return AppColors.error;
      case CoachNotificationType.aiReviewRequired:
        return AppColors.voltGreen;
      case CoachNotificationType.exerciseCompleted:
        return Colors.cyanAccent;
      case CoachNotificationType.invitationAccepted:
      case CoachNotificationType.teamAnnouncement:
        return Colors.amberAccent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      isSelected: !notification.isRead,
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _getIconColor().withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(_getIcon(), color: _getIconColor(), size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        notification.getTitle(l10n.localeName),
                        style: AppTypography.headlineMd(
                          color: notification.isRead
                              ? AppColors.onSurface
                              : AppColors.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (!notification.isRead)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.voltGreen,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  notification.getBody(l10n.localeName),
                  style: AppTypography.bodyMd(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    if (notification.teamName != null)
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: AppBadge(
                          label: notification.teamName!,
                          backgroundColor: AppColors.surfaceContainerHighest,
                        ),
                      ),
                    Text(
                      _formatTime(notification.timestamp),
                      style: AppTypography.labelCaps(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else {
      return '${diff.inDays}d ago';
    }
  }
}
