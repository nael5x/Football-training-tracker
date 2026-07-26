import 'package:flutter/foundation.dart';
import '../../models/coach/coach_affiliation.dart';
import '../../models/coach/coach_profile.dart';

class MockCoachProfileRepository extends ChangeNotifier {
  CoachProfile? _profile;
  CoachAffiliation? _draftAffiliation;

  MockCoachProfileRepository() {
    _initDefault();
  }

  void _initDefault() {
    _profile = const CoachProfile(
      id: 'coach-01',
      fullName: 'Alex Vance',
      phone: '+1 555-0192',
      email: 'alex.vance@footballapp.com',
      country: 'United Kingdom',
      city: 'London',
      preferredLanguage: 'English',
      experienceYears: 8,
      licenses: ['UEFA A License', 'FA Youth Award'],
      specialization: 'Tactical & Midfield Performance',
      specializationAr: 'التكتيك وأداء خط الوسط',
      specializationTr: 'Taktik ve Orta Saha Performansı',
      bio:
          'Former professional player turned head academy coach with 8+ years experience in youth development.',
      bioAr:
          'لاعب محترف سابق تحول إلى مدرب أكاديمية رئيسي مع أكثر من 8 سنوات من الخبرة في تطوير الشباب.',
      bioTr:
          'Genç gelişiminde 8+ yıl deneyime sahip eski profesyonel oyuncudan akademi baş antrenörüne dönüşüm.',
      affiliation: CoachAffiliation(
        type: CoachAffiliationType.organization,
        organizationName: 'Metropolitan Youth FC',
        roleTitle: 'Head Youth Coach',
        invitationCode: 'METRO-2026',
      ),
    );
  }

  CoachProfile? get profile => _profile;
  CoachAffiliation? get draftAffiliation => _draftAffiliation;

  void saveProfileSetup({
    required String fullName,
    required String phone,
    required String email,
    required String country,
    required String city,
    required String preferredLanguage,
    required int experienceYears,
    required List<String> licenses,
    required String specialization,
    required String bio,
  }) {
    _profile = CoachProfile(
      id: _profile?.id ?? 'coach-01',
      fullName: fullName,
      phone: phone,
      email: email,
      country: country,
      city: city,
      preferredLanguage: preferredLanguage,
      experienceYears: experienceYears,
      licenses: licenses,
      specialization: specialization,
      bio: bio,
      avatarUrl: _profile?.avatarUrl,
      affiliation: _profile?.affiliation,
    );
    notifyListeners();
  }

  void saveAffiliationSetup(CoachAffiliation affiliation) {
    _draftAffiliation = affiliation;
    if (_profile != null) {
      _profile = _profile!.copyWith(affiliation: affiliation);
    }
    notifyListeners();
  }
}
