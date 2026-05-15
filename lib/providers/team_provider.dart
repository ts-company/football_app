import 'package:flutter/material.dart';
import '../models/team.dart';
import '../services/api_service.dart';

class TeamProvider with ChangeNotifier {
  final ApiService apiService;
  List<Team> _teams = [];
  Team? _selectedTeam;
  bool _isLoading = false;

  TeamProvider({ApiService? apiService}) : apiService = apiService ?? ApiService() {
    fetchTeams();
  }

  List<Team> get teams => _teams;
  Team? get selectedTeam => _selectedTeam;
  bool get isLoading => _isLoading;

  List<Team> get rankedTeams {
    List<Team> sorted = [..._teams];
    sorted.sort((a, b) => b.points.compareTo(a.points));
    return sorted;
  }

  Future<void> fetchTeams() async {
    _isLoading = true;
    notifyListeners();

    _teams = await apiService.fetchTeams();
    _isLoading = false;
    notifyListeners();
  }
  // Select a team to view details or challenge
  void selectTeam(int teamId) {
    final index = _teams.indexWhere((team) => team.id == teamId);
    _selectedTeam = index != -1 ? _teams[index] : null;
    notifyListeners();
  }
   // Update team stats after a match result
  void updateTeamStats(int teamId, bool won) {
    final index = _teams.indexWhere((team) => team.id == teamId);
    if (index != -1) {
      Team team = _teams[index];
      if (won) {
        team = team.copyWith(
          wins: team.wins + 1,
          points: team.points + 10,
          rating: team.rating + 0.5,
        );
      } else {
        team = team.copyWith(
          losses: team.losses + 1,
          rating: (team.rating - 0.5).clamp(0, 5),
        );
      }
      _teams[index] = team;
      notifyListeners();
    }
  }
}