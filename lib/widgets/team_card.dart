import 'package:flutter/material.dart';
import '../models/team.dart';

class TeamCard extends StatelessWidget {
  final Team team;
  final int rank;
  final VoidCallback onTap;

  const TeamCard({
    Key? key,
    required this.team,
    required this.rank,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getRankColor(),
          foregroundColor: Colors.white,
          child: Text(
            '$rank',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          team.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text('${team.city} • ${team.wins}W - ${team.losses}L'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${team.points.toStringAsFixed(0)} pts',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.blue,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '⭐ ${team.rating.toStringAsFixed(1)}',
              style: const TextStyle(fontSize: 12, color: Colors.amber),
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }

  Color _getRankColor() {
    if (rank == 1) return Colors.amber;
    if (rank == 2) return Colors.grey;
    if (rank == 3) return Colors.orange;
    return Colors.blue;
  }
}