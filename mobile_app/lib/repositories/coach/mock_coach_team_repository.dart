import 'package:flutter/foundation.dart';
import '../../models/coach/team.dart';

class MockCoachTeamRepository extends ChangeNotifier {
  final List<Team> _teams = [];

  MockCoachTeamRepository() {
    _initDefaults();
  }

  void _initDefaults() {
    _teams.addAll([
      const Team(
        id: 'team-01',
        name: 'Metropolitan U17 Academy',
        ageGroup: 'U17',
        category: 'Academy',
        trainingLevel: 'Elite Youth',
        mainObjective: 'High Pressing & Ball Circulation',
        capacity: 22,
        activePlayerCount: 18,
        season: '2025/2026',
        primaryColorHex: '#C3F400',
      ),
      const Team(
        id: 'team-02',
        name: 'Apex Pro Development',
        ageGroup: 'U19',
        category: 'Development',
        trainingLevel: 'Advanced',
        mainObjective: 'Tactical Discipline & Physicality',
        capacity: 25,
        activePlayerCount: 21,
        season: '2025/2026',
        primaryColorHex: '#3B82F6',
      ),
    ]);
  }

  List<Team> get teams => List.unmodifiable(_teams);
  Team? get primaryTeam => _teams.isNotEmpty ? _teams.first : null;
  int get totalActivePlayers =>
      _teams.fold(0, (sum, team) => sum + team.activePlayerCount);

  void addTeam(Team team) {
    _teams.add(team);
    notifyListeners();
  }
}
