import 'package:flutter/material.dart';
import '../models/challenge.dart';
import '../services/api_service.dart';

class ChallengeProvider with ChangeNotifier {
  final ApiService apiService;
  List<Challenge> _challenges = [];
  bool _isLoading = false;

  List<Challenge> get challenges => _challenges;
  bool get isLoading => _isLoading;

  List<Challenge> get pendingChallenges =>
      _challenges.where((c) => c.status == ChallengeStatus.pending).toList();

  List<Challenge> get acceptedChallenges =>
      _challenges.where((c) => c.status == ChallengeStatus.accepted).toList();

  List<Challenge> get completedChallenges =>
      _challenges.where((c) => c.status == ChallengeStatus.completed).toList();

  ChallengeProvider({ApiService? apiService}) : apiService = apiService ?? ApiService() {
    fetchChallenges();
  }

  Future<void> fetchChallenges() async {
    _isLoading = true;
    notifyListeners();

    _challenges = await apiService.fetchChallenges();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> acceptChallenge(int challengeId) async {
    _isLoading = true;
    notifyListeners();

    final updated = await apiService.acceptChallenge(challengeId);
    if (updated != null) {
      final index = _challenges.indexWhere((c) => c.id == challengeId);
      if (index != -1) {
        _challenges[index] = updated;
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> rejectChallenge(int challengeId) async {
    _isLoading = true;
    notifyListeners();

    final updated = await apiService.rejectChallenge(challengeId);
    if (updated != null) {
      final index = _challenges.indexWhere((c) => c.id == challengeId);
      if (index != -1) {
        _challenges[index] = updated;
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> completeChallenge(int challengeId, int winnerTeamId) async {
    _isLoading = true;
    notifyListeners();

    final updated = await apiService.completeChallenge(challengeId, winnerTeamId);
    if (updated != null) {
      final index = _challenges.indexWhere((c) => c.id == challengeId);
      if (index != -1) {
        _challenges[index] = updated;
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> createChallenge({
    required int challengerTeamId,
    required int challengedTeamId,
    required String challengerTeamName,
    required String challengedTeamName,
    required DateTime matchDate,
    required String location,
    required double fee,
  }) async {
    _isLoading = true;
    notifyListeners();

    final newChallenge = await apiService.createChallenge(
      challengerTeamId: challengerTeamId,
      challengedTeamId: challengedTeamId,
      challengerTeamName: challengerTeamName,
      challengedTeamName: challengedTeamName,
      matchDate: matchDate,
      location: location,
      fee: fee,
    );

    if (newChallenge != null) {
      _challenges.add(newChallenge);
    }

    _isLoading = false;
    notifyListeners();
  }
}