import 'package:flutter/material.dart';
import '../models/user_role.dart';

class MockAuthRepository extends ChangeNotifier {
  UserRole _selectedRole = UserRole.player;
  OrganizationType _selectedOrgType = OrganizationType.academy;
  CoachType _selectedCoachType = CoachType.headCoach;

  UserRole get selectedRole => _selectedRole;
  OrganizationType get selectedOrgType => _selectedOrgType;
  CoachType get selectedCoachType => _selectedCoachType;

  void selectRole(UserRole role) {
    _selectedRole = role;
    notifyListeners();
  }

  void selectOrgType(OrganizationType orgType) {
    _selectedOrgType = orgType;
    notifyListeners();
  }

  void selectCoachType(CoachType coachType) {
    _selectedCoachType = coachType;
    notifyListeners();
  }
}
