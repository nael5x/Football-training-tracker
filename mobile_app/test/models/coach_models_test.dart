import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/models/coach/coach_affiliation.dart';
import 'package:mobile_app/models/coach/coach_notification.dart';
import 'package:mobile_app/models/coach/coach_profile.dart';
import 'package:mobile_app/models/coach/team.dart';

void main() {
  group('Coach Models Tests', () {
    test('CoachProfile equality and copyWith', () {
      const profile1 = CoachProfile(
        id: 'c1',
        fullName: 'Coach Alex',
        phone: '+1234567890',
        email: 'alex@test.com',
        country: 'UK',
        city: 'London',
        preferredLanguage: 'English',
        experienceYears: 5,
        licenses: ['UEFA B'],
        specialization: 'Tactics',
        bio: 'Bio text',
      );

      final profile2 = profile1.copyWith(fullName: 'Coach Alex Vance');

      expect(profile1.id, equals('c1'));
      expect(profile2.fullName, equals('Coach Alex Vance'));
      expect(profile2.email, equals('alex@test.com'));
      expect(profile1 == profile2, isFalse);
    });

    test('CoachAffiliation organization vs independent', () {
      const orgAffiliation = CoachAffiliation(
        type: CoachAffiliationType.organization,
        invitationCode: 'METRO-2026',
        organizationName: 'Metropolitan Youth FC',
        roleTitle: 'Head Youth Coach',
      );

      const indAffiliation = CoachAffiliation(
        type: CoachAffiliationType.independent,
        profileName: 'NextGen Elite Training',
        trainingLocation: 'Pitch 3',
        targetAgeGroups: ['U17'],
        playerCapacity: 20,
      );

      expect(orgAffiliation.type, equals(CoachAffiliationType.organization));
      expect(orgAffiliation.organizationName, equals('Metropolitan Youth FC'));
      expect(indAffiliation.type, equals(CoachAffiliationType.independent));
      expect(indAffiliation.playerCapacity, equals(20));
    });

    test('Team equality and copyWith', () {
      const team1 = Team(
        id: 't1',
        name: 'Academy U17',
        ageGroup: 'U17',
        category: 'Academy',
        trainingLevel: 'Elite',
        mainObjective: 'Pressing',
        capacity: 22,
        activePlayerCount: 18,
        season: '2025/2026',
      );

      final team2 = team1.copyWith(activePlayerCount: 20);

      expect(team1.name, equals('Academy U17'));
      expect(team2.activePlayerCount, equals(20));
      expect(team1 == team2, isFalse);
    });

    test('CoachNotification state and copyWith', () {
      final now = DateTime.now();
      final notif1 = CoachNotification(
        id: 'n1',
        type: CoachNotificationType.playerPainAlert,
        title: 'Pain Alert',
        body: 'Hamstring issue',
        timestamp: now,
        isRead: false,
      );

      final notif2 = notif1.copyWith(isRead: true);

      expect(notif1.isRead, isFalse);
      expect(notif2.isRead, isTrue);
      expect(notif2.type, equals(CoachNotificationType.playerPainAlert));
    });
  });
}
