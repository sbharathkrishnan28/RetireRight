import 'package:flutter/material.dart';
import '../theme.dart';
import '../services/api_service.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({Key? key}) : super(key: key);

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  List<dynamic> leaderboard = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  void _fetchData() async {
    final res = await ApiService.getLeaderboard();
    if (res['success']) {
      setState(() {
        leaderboard = res['data'];
        isLoading = false;
      });
    } else {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const Center(child: CircularProgressIndicator());

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const GlassCard(
              opacity: 0.1,
              child: Row(
                children: [
                  CircleAvatar(child: Text("🏆")),
                  SizedBox(width: 12),
                  Text("Community Insights", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ...leaderboard.asMap().entries.map((entry) {
              int rank = entry.key + 1;
              var user = entry.value;
              String medal = rank == 1 ? "🥇" : rank == 2 ? "🥈" : rank == 3 ? "🥉" : "#$rank";
              return GlassCard(
                opacity: 0.05,
                child: ListTile(
                  leading: Text(medal, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  title: Text(user['phone'] ?? 'Gen Z Saver'),
                  subtitle: Text("Level ${user['level'] ?? 1}"),
                  trailing: Text("${user['totalXP'] ?? 0} XP", style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
                ),
              );
            }).toList()
          ],
        ),
      ),
    );
  }
}
