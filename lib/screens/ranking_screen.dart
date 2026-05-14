import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/team_provider.dart';
import '../widgets/team_card.dart';

class RankingsScreen extends StatelessWidget {
  const RankingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<TeamProvider>(
      builder: (context, teamProvider, _) {
        if (teamProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final rankedTeams = teamProvider.rankedTeams;

        return ListView.builder(
          itemCount: rankedTeams.length,
          itemBuilder: (context, index) {
            return TeamCard(
              team: rankedTeams[index],
              rank: index + 1,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${rankedTeams[index].name} - View details'),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}