import 'package:flutter/foundation.dart';
import '../../models/coach/coach_notification.dart';

class MockCoachNotificationRepository extends ChangeNotifier {
  final List<CoachNotification> _notifications = [];

  MockCoachNotificationRepository() {
    _initDefaults();
  }

  void _initDefaults() {
    final now = DateTime.now();
    _notifications.addAll([
      CoachNotification(
        id: 'notif-01',
        type: CoachNotificationType.playerPainAlert,
        title: 'Player Pain Alert',
        titleAr: 'تنبيه ألم اللاعب',
        titleTr: 'Oyuncu Ağrı Uyarısı',
        body:
            'Marcus Rash (U17) reported mild hamstring tightness after Sprint Drill.',
        bodyAr:
            'أبلغ Marcus Rash (تحت 17) عن شد خفيف في أوتار الركبة بعد تدريب الركض.',
        bodyTr:
            'Marcus Rash (U17) depar antrenmanından sonra hafif arka adale gerginliği bildirdi.',
        timestamp: now.subtract(const Duration(minutes: 12)),
        isRead: false,
        playerName: 'Marcus Rash',
        teamName: 'Metropolitan U17',
      ),
      CoachNotification(
        id: 'notif-02',
        type: CoachNotificationType.aiReviewRequired,
        title: 'AI Analysis Complete',
        titleAr: 'اكتمل تحليل الذكاء الاصطناعي',
        titleTr: 'Yapay Zeka Analizi Tamamlandı',
        body: 'First Touch Drill analysis ready for review (Score 94%).',
        bodyAr: 'تحليل تدريب اللمسة الأولى جاهز للمراجعة (الدرجة 94%).',
        bodyTr: 'İlk Temas Antrenmanı analizi incelemeye hazır (Skor %94).',
        timestamp: now.subtract(const Duration(minutes: 45)),
        isRead: false,
        playerName: 'Tariq Al-Mansoor',
        teamName: 'Metropolitan U17',
      ),
      CoachNotification(
        id: 'notif-03',
        type: CoachNotificationType.exerciseCompleted,
        title: 'Exercise Submitted',
        titleAr: 'تم إرسال التدريب',
        titleTr: 'Egzersiz Gönderildi',
        body: 'Lucas Silva completed 5/5 sets of Wall Passing Circuit.',
        bodyAr: 'أكمل Lucas Silva 5/5 مجموعات من دائرة تمرير الجدار.',
        bodyTr: 'Lucas Silva, Duvar Pası Döngüsünün 5/5 setini tamamladı.',
        timestamp: now.subtract(const Duration(hours: 2)),
        isRead: false,
        playerName: 'Lucas Silva',
        teamName: 'Apex Pro Youth',
      ),
      CoachNotification(
        id: 'notif-04',
        type: CoachNotificationType.deadlineMissed,
        title: 'Assignment Overdue',
        titleAr: 'مهمة متأخرة',
        titleTr: 'Gecikmiş Görev',
        body: 'Sami Yılmaz missed deadline for Tactical Positioning Quiz.',
        bodyAr: 'فات Sami Yılmaz الموعد النهائي لاختبار التمركز التكتيكي.',
        bodyTr:
            'Sami Yılmaz, Taktiksel Pozisyon Testi için son tarihi kaçırdı.',
        timestamp: now.subtract(const Duration(hours: 4)),
        isRead: true,
        playerName: 'Sami Yılmaz',
        teamName: 'Metropolitan U17',
      ),
      CoachNotification(
        id: 'notif-05',
        type: CoachNotificationType.invitationAccepted,
        title: 'Invitation Accepted',
        titleAr: 'تم قبول الدعوة',
        titleTr: 'Davet Kabul Edildi',
        body:
            'Emre Demir joined Metropolitan U17 Academy using code METRO-2026.',
        bodyAr:
            'انضم Emre Demir إلى أكاديمية Metropolitan U17 باستخدام الرمز METRO-2026.',
        bodyTr:
            'Emre Demir, METRO-2026 kodunu kullanarak Metropolitan U17 Akademisine katıldı.',
        timestamp: now.subtract(const Duration(hours: 6)),
        isRead: true,
        playerName: 'Emre Demir',
        teamName: 'Metropolitan U17',
      ),
      CoachNotification(
        id: 'notif-06',
        type: CoachNotificationType.teamAnnouncement,
        title: 'Team Announcement Posted',
        titleAr: 'تم نشر إعلان الفريق',
        titleTr: 'Takım Duyurusu Yayınlandı',
        body: 'Tomorrow morning field session moved to Pitch B due to rain.',
        bodyAr: 'تم نقل جلسة الصباح الميدانية غدًا إلى الملعب ب بسبب المطر.',
        bodyTr:
            'Yarın sabahki saha çalışması yağmur nedeniyle B Sahasına alındı.',
        timestamp: now.subtract(const Duration(days: 1)),
        isRead: true,
        teamName: 'Metropolitan U17',
      ),
    ]);
  }

  List<CoachNotification> get notifications =>
      List.unmodifiable(_notifications);

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  List<CoachNotification> getFiltered(String filterKey) {
    switch (filterKey.toLowerCase()) {
      case 'unread':
        return _notifications.where((n) => !n.isRead).toList();
      case 'urgent':
        return _notifications
            .where(
              (n) =>
                  n.type == CoachNotificationType.playerPainAlert ||
                  n.type == CoachNotificationType.deadlineMissed,
            )
            .toList();
      case 'submissions':
        return _notifications
            .where((n) => n.type == CoachNotificationType.exerciseCompleted)
            .toList();
      case 'ai_reviews':
        return _notifications
            .where((n) => n.type == CoachNotificationType.aiReviewRequired)
            .toList();
      case 'all':
      default:
        return _notifications;
    }
  }

  void markAsRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
      notifyListeners();
    }
  }

  void markAllAsRead() {
    for (int i = 0; i < _notifications.length; i++) {
      _notifications[i] = _notifications[i].copyWith(isRead: true);
    }
    notifyListeners();
  }
}
