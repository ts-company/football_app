import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/challenge_provider.dart';
import '../models/challenge.dart';
import '../widgets/challenge_card.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ChallengeProvider>(
      builder: (context, challengeProvider, _) {
        if (challengeProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return DefaultTabController(
          length: 3,
          child: Column(
            children: [
              TabBar(
                tabs: const [
                  Tab(text: 'Pending'),
                  Tab(text: 'Accepted'),
                  Tab(text: 'Completed'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    _ChallengeList(
                      challenges: challengeProvider.pendingChallenges,
                      onAccept: (id) async {
                        await challengeProvider.acceptChallenge(id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Challenge accepted!')),
                        );
                      },
                      onReject: (id) async {
                        await challengeProvider.rejectChallenge(id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Challenge rejected')),
                        );
                      },
                    ),
                    _ChallengeList(
                      challenges: challengeProvider.acceptedChallenges,
                    ),
                    _CompletedChallengeList(
                      challenges: challengeProvider.completedChallenges,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ChallengeList extends StatelessWidget {
  final List<Challenge> challenges;
  final Function(int)? onAccept;
  final Function(int)? onReject;

  const _ChallengeList({
    required this.challenges,
    this.onAccept,
    this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    if (challenges.isEmpty) {
      return Center(
        child: Text(
          'No challenges',
          style: TextStyle(color: Colors.grey[600]),
        ),
      );
    }

    return ListView.builder(
      itemCount: challenges.length,
      itemBuilder: (context, index) {
        return ChallengeCard(
          challenge: challenges[index],
          onAccept: onAccept != null ? () => onAccept!(challenges[index].id) : null,
          onReject: onReject != null ? () => onReject!(challenges[index].id) : null,
        );
      },
    );
  }
}

class _CompletedChallengeList extends StatelessWidget {
  final List<Challenge> challenges;

  const _CompletedChallengeList({required this.challenges});

  @override
  Widget build(BuildContext context) {
    if (challenges.isEmpty) {
      return Center(
        child: Text(
          'No completed challenges',
          style: TextStyle(color: Colors.grey[600]),
        ),
      );
    }

    return ListView.builder(
      itemCount: challenges.length,
      itemBuilder: (context, index) {
        final challenge = challenges[index];
        final winnerName = challenge.winnerTeamId == challenge.challengerTeamId
            ? challenge.challengerTeamName
            : challenge.challengedTeamName;

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${challenge.challengerTeamName} vs ${challenge.challengedTeamName}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.amber[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '🏆 Winner: $winnerName',
                    style: TextStyle(
                      color: Colors.amber[900],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Prize: \$${(challenge.fee * 0.7).toStringAsFixed(0)}',
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}