import 'coach_affiliation.dart';

class CoachProfile {
  final String id;
  final String fullName;
  final String phone;
  final String email;
  final String country;
  final String city;
  final String preferredLanguage;
  final int experienceYears;
  final List<String> licenses;
  final String specialization;
  final String specializationAr;
  final String specializationTr;
  final String bio;
  final String bioAr;
  final String bioTr;
  final String? avatarUrl;
  final CoachAffiliation? affiliation;

  const CoachProfile({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.email,
    required this.country,
    required this.city,
    required this.preferredLanguage,
    required this.experienceYears,
    required this.licenses,
    required this.specialization,
    this.specializationAr = '',
    this.specializationTr = '',
    required this.bio,
    this.bioAr = '',
    this.bioTr = '',
    this.avatarUrl,
    this.affiliation,
  });

  CoachProfile copyWith({
    String? id,
    String? fullName,
    String? phone,
    String? email,
    String? country,
    String? city,
    String? preferredLanguage,
    int? experienceYears,
    List<String>? licenses,
    String? specialization,
    String? specializationAr,
    String? specializationTr,
    String? bio,
    String? bioAr,
    String? bioTr,
    String? avatarUrl,
    CoachAffiliation? affiliation,
  }) {
    return CoachProfile(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      country: country ?? this.country,
      city: city ?? this.city,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      experienceYears: experienceYears ?? this.experienceYears,
      licenses: licenses ?? this.licenses,
      specialization: specialization ?? this.specialization,
      specializationAr: specializationAr ?? this.specializationAr,
      specializationTr: specializationTr ?? this.specializationTr,
      bio: bio ?? this.bio,
      bioAr: bioAr ?? this.bioAr,
      bioTr: bioTr ?? this.bioTr,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      affiliation: affiliation ?? this.affiliation,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CoachProfile &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          fullName == other.fullName &&
          phone == other.phone &&
          email == other.email &&
          country == other.country &&
          city == other.city &&
          preferredLanguage == other.preferredLanguage &&
          experienceYears == other.experienceYears &&
          specialization == other.specialization &&
          specializationAr == other.specializationAr &&
          specializationTr == other.specializationTr &&
          bio == other.bio &&
          bioAr == other.bioAr &&
          bioTr == other.bioTr &&
          avatarUrl == other.avatarUrl &&
          affiliation == other.affiliation;

  @override
  int get hashCode =>
      id.hashCode ^
      fullName.hashCode ^
      phone.hashCode ^
      email.hashCode ^
      country.hashCode ^
      city.hashCode ^
      preferredLanguage.hashCode ^
      experienceYears.hashCode ^
      specialization.hashCode ^
      specializationAr.hashCode ^
      specializationTr.hashCode ^
      bio.hashCode ^
      bioAr.hashCode ^
      bioTr.hashCode ^
      avatarUrl.hashCode ^
      affiliation.hashCode;

  String getSpecialization(String langCode) {
    if (langCode == 'ar' && specializationAr.isNotEmpty) {
      return specializationAr;
    }
    if (langCode == 'tr' && specializationTr.isNotEmpty) {
      return specializationTr;
    }
    return specialization;
  }

  String getBio(String langCode) {
    if (langCode == 'ar' && bioAr.isNotEmpty) {
      return bioAr;
    }
    if (langCode == 'tr' && bioTr.isNotEmpty) {
      return bioTr;
    }
    return bio;
  }
}
