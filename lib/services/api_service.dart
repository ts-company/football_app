import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/app_config.dart';
import '../data/mock_data.dart';
import '../models/challenge.dart';
import '../models/team.dart';
import '../models/user.dart';

class ApiService {
  final String baseUrl;
  final bool useMock;
  final http.Client client;

  ApiService({String? baseUrl, bool? useMock, http.Client? client})
      : baseUrl = baseUrl ?? AppConfig.backendBaseUrl,
        useMock = useMock ?? AppConfig.useMockBackend,
        client = client ?? http.Client();

  bool get _shouldUseMock => useMock || baseUrl.isEmpty;

  Future<User?> login(String email, String password) async {
    if (_shouldUseMock) {
      await Future.delayed(const Duration(milliseconds: 500));
      return mockCurrentUser;
    }

    final response = await client.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      return User.fromJson(jsonDecode(response.body));
    }

    return null;
  }

  Future<User?> register(String name, String email, String password) async {
    if (_shouldUseMock) {
      await Future.delayed(const Duration(milliseconds: 500));
      return User(
        id: 99,
        name: name,
        email: email,
        password: password,
        walletBalance: 0.0,
      );
    }

    final response = await client.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 201) {
      return User.fromJson(jsonDecode(response.body));
    }

    return null;
  }

  Future<List<Team>> fetchTeams() async {
    if (_shouldUseMock) {
      await Future.delayed(const Duration(milliseconds: 500));
      return mockTeams;
    }

    final response = await client.get(
      Uri.parse('$baseUrl/teams'),
      headers: {'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final List decoded = jsonDecode(response.body) as List;
      return decoded.map((item) => Team.fromJson(item)).toList();
    }

    return [];
  }

  Future<List<Challenge>> fetchChallenges() async {
    if (_shouldUseMock) {
      await Future.delayed(const Duration(milliseconds: 500));
      return mockChallenges;
    }

    final response = await client.get(
      Uri.parse('$baseUrl/challenges'),
      headers: {'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final List decoded = jsonDecode(response.body) as List;
      return decoded.map((item) => Challenge.fromJson(item)).toList();
    }

    return [];
  }

  Future<Challenge?> acceptChallenge(int challengeId) async {
    if (_shouldUseMock) {
      await Future.delayed(const Duration(milliseconds: 500));
      final index = mockChallenges.indexWhere((it) => it.id == challengeId);
      if (index == -1) return null;
      return mockChallenges[index].copyWith(status: ChallengeStatus.accepted);
    }

    final response = await client.post(
      Uri.parse('$baseUrl/challenges/$challengeId/accept'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      return Challenge.fromJson(jsonDecode(response.body));
    }

    return null;
  }

  Future<Challenge?> rejectChallenge(int challengeId) async {
    if (_shouldUseMock) {
      await Future.delayed(const Duration(milliseconds: 500));
      final index = mockChallenges.indexWhere((it) => it.id == challengeId);
      if (index == -1) return null;
      return mockChallenges[index].copyWith(status: ChallengeStatus.rejected);
    }

    final response = await client.post(
      Uri.parse('$baseUrl/challenges/$challengeId/reject'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      return Challenge.fromJson(jsonDecode(response.body));
    }

    return null;
  }

  Future<Challenge?> completeChallenge(int challengeId, int winnerTeamId) async {
    if (_shouldUseMock) {
      await Future.delayed(const Duration(milliseconds: 500));
      final index = mockChallenges.indexWhere((it) => it.id == challengeId);
      if (index == -1) return null;
      return mockChallenges[index].copyWith(
        status: ChallengeStatus.completed,
        winnerTeamId: winnerTeamId,
      );
    }

    final response = await client.post(
      Uri.parse('$baseUrl/challenges/$challengeId/complete'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'winnerTeamId': winnerTeamId}),
    );

    if (response.statusCode == 200) {
      return Challenge.fromJson(jsonDecode(response.body));
    }

    return null;
  }

  Future<Challenge?> createChallenge({
    required int challengerTeamId,
    required int challengedTeamId,
    required String challengerTeamName,
    required String challengedTeamName,
    required DateTime matchDate,
    required String location,
    required double fee,
  }) async {
    if (_shouldUseMock) {
      await Future.delayed(const Duration(milliseconds: 500));
      final nextId = mockChallenges.isEmpty
          ? 1
          : mockChallenges.map((item) => item.id).reduce((a, b) => a > b ? a : b) + 1;
      return Challenge(
        id: nextId,
        challengerTeamId: challengerTeamId,
        challengedTeamId: challengedTeamId,
        challengerTeamName: challengerTeamName,
        challengedTeamName: challengedTeamName,
        status: ChallengeStatus.pending,
        matchDate: matchDate,
        location: location,
        fee: fee,
      );
    }

    final response = await client.post(
      Uri.parse('$baseUrl/challenges'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'challengerTeamId': challengerTeamId,
        'challengedTeamId': challengedTeamId,
        'challengerTeamName': challengerTeamName,
        'challengedTeamName': challengedTeamName,
        'matchDate': matchDate.toIso8601String(),
        'location': location,
        'fee': fee,
      }),
    );

    if (response.statusCode == 201) {
      return Challenge.fromJson(jsonDecode(response.body));
    }

    return null;
  }
}
