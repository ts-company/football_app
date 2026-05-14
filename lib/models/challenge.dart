enum ChallengeStatus { pending, accepted, completed, rejected }

extension ChallengeStatusX on ChallengeStatus {
  String toShortString() => toString().split('.').last;

  static ChallengeStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'accepted':
        return ChallengeStatus.accepted;
      case 'completed':
        return ChallengeStatus.completed;
      case 'rejected':
        return ChallengeStatus.rejected;
      case 'pending':
      default:
        return ChallengeStatus.pending;
    }
  }
}

class Challenge {
  final int id;
  final int challengerTeamId;
  final int challengedTeamId;
  final String challengerTeamName;
  final String challengedTeamName;
  final ChallengeStatus status;
  final DateTime matchDate;
  final String location;
  final double fee;
  final int? winnerTeamId;

  Challenge({
    required this.id,
    required this.challengerTeamId,
    required this.challengedTeamId,
    required this.challengerTeamName,
    required this.challengedTeamName,
    required this.status,
    required this.matchDate,
    required this.location,
    required this.fee,
    this.winnerTeamId,
  });

  factory Challenge.fromJson(Map<String, dynamic> json) {
    return Challenge(
      id: json['id'] as int,
      challengerTeamId: json['challengerTeamId'] as int,
      challengedTeamId: json['challengedTeamId'] as int,
      challengerTeamName: json['challengerTeamName'] as String,
      challengedTeamName: json['challengedTeamName'] as String,
      status: ChallengeStatusX.fromString(json['status'] as String),
      matchDate: DateTime.parse(json['matchDate'] as String),
      location: json['location'] as String,
      fee: (json['fee'] as num).toDouble(),
      winnerTeamId: json['winnerTeamId'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'challengerTeamId': challengerTeamId,
      'challengedTeamId': challengedTeamId,
      'challengerTeamName': challengerTeamName,
      'challengedTeamName': challengedTeamName,
      'status': status.toShortString(),
      'matchDate': matchDate.toIso8601String(),
      'location': location,
      'fee': fee,
      'winnerTeamId': winnerTeamId,
    };
  }

  Challenge copyWith({
    int? id,
    int? challengerTeamId,
    int? challengedTeamId,
    String? challengerTeamName,
    String? challengedTeamName,
    ChallengeStatus? status,
    DateTime? matchDate,
    String? location,
    double? fee,
    int? winnerTeamId,
  }) {
    return Challenge(
      id: id ?? this.id,
      challengerTeamId: challengerTeamId ?? this.challengerTeamId,
      challengedTeamId: challengedTeamId ?? this.challengedTeamId,
      challengerTeamName: challengerTeamName ?? this.challengerTeamName,
      challengedTeamName: challengedTeamName ?? this.challengedTeamName,
      status: status ?? this.status,
      matchDate: matchDate ?? this.matchDate,
      location: location ?? this.location,
      fee: fee ?? this.fee,
      winnerTeamId: winnerTeamId ?? this.winnerTeamId,
    );
  }
}