import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/models/coach/coach_affiliation.dart';
import 'package:mobile_app/models/coach/team.dart';
import 'package:mobile_app/repositories/coach/mock_coach_notification_repository.dart';
import 'package:mobile_app/repositories/coach/mock_coach_profile_repository.dart';
import 'package:mobile_app/repositories/coach/mock_coach_team_repository.dart';

void main() {
  group('Mock Coach Repositories Tests', () {
    test('MockCoachProfileRepository saves profile setup and affiliation', () {
      final repo = MockCoachProfileRepository();
      expect(repo.profile, isNotNull);

      repo.saveProfileSetup(
        fullName: 'Updated Name',
        phone: '+1 111-222',
        email: 'test@coach.com',
        country: 'Turkey',
        city: 'Istanbul',
        preferredLanguage: 'Turkish',
        experienceYears: 10,
        licenses: ['UEFA PRO'],
        specialization: 'Tactical',
        bio: 'Updated bio',
      );

      expect(repo.profile?.fullName, equals('Updated Name'));
      expect(repo.profile?.experienceYears, equals(10));

      const affiliation = CoachAffiliation(
        type: CoachAffiliationType.organization,
        invitationCode: 'NEW-CODE',
        organizationName: 'Galatasaray Academy',
        roleTitle: 'U17 Head Coach',
      );

      repo.saveAffiliationSetup(affiliation);
      expect(
        repo.profile?.affiliation?.organizationName,
        equals('Galatasaray Academy'),
      );
    });

    test(
      'MockCoachTeamRepository stores teams and calculates active player count',
      () {
        final repo = MockCoachTeamRepository();
        expect(repo.teams.length, equals(2));
        expect(repo.totalActivePlayers, equals(39));

        const newTeam = Team(
          id: 't3',
          name: 'Academy U15',
          ageGroup: 'U15',
          category: 'Youth',
          trainingLevel: 'Intermediate',
          mainObjective: 'Passing',
          capacity: 20,
          activePlayerCount: 15,
          season: '2025/2026',
        );

        repo.addTeam(newTeam);
        expect(repo.teams.length, equals(3));
        expect(repo.totalActivePlayers, equals(54));
      },
    );

    test(
      'MockCoachNotificationRepository filters and marks notifications as read',
      () {
        final repo = MockCoachNotificationRepository();
        expect(repo.notifications.isNotEmpty, isTrue);
        expect(repo.unreadCount, equals(3));

        final unread = repo.getFiltered('unread');
        expect(unread.length, equals(3));

        final urgent = repo.getFiltered('urgent');
        expect(urgent.isNotEmpty, isTrue);

        final firstId = repo.notifications.first.id;
        repo.markAsRead(firstId);
        expect(repo.unreadCount, equals(2));

        repo.markAllAsRead();
        expect(repo.unreadCount, equals(0));
      },
    );
  });
}
