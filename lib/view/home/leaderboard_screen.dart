
import 'package:flutter/material.dart';
import '../../modal/score_modal.dart';

class LeaderboardView extends StatefulWidget {
  const LeaderboardView({super.key});

  @override
  State<LeaderboardView> createState() => _LeaderboardViewState();
}

class _LeaderboardViewState extends State<LeaderboardView>
    with TickerProviderStateMixin {
  late TabController _tabController;

  // ===== Static Sample Data =====
  final List<ScoreModel> sampleLeaderboard = [
    ScoreModel(displayName: "Alice", wins: 30, losses: 5, draws: 2, totalGames: 37, winRate: 0.81),
    ScoreModel(displayName: "Bob", wins: 25, losses: 10, draws: 5, totalGames: 40, winRate: 0.625),
    ScoreModel(displayName: "Charlie", wins: 20, losses: 12, draws: 8, totalGames: 40, winRate: 0.5),
    ScoreModel(displayName: "David", wins: 15, losses: 10, draws: 5, totalGames: 30, winRate: 0.5),
    ScoreModel(displayName: "Eva", wins: 12, losses: 8, draws: 4, totalGames: 24, winRate: 0.5),
    ScoreModel(displayName: "Frank", wins: 10, losses: 15, draws: 5, totalGames: 30, winRate: 0.33),
    ScoreModel(displayName: "Grace", wins: 8, losses: 12, draws: 4, totalGames: 24, winRate: 0.33),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
        backgroundColor: Colors.indigo.shade600,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'All Time'),
            Tab(text: 'This Month'),
            Tab(text: 'This Week'),
          ],
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.indigo.shade50, Colors.white],
          ),
        ),
        child: TabBarView(
          controller: _tabController,
          children: [
            _buildLeaderboardTab(sampleLeaderboard),
            _buildLeaderboardTab(sampleLeaderboard),
            _buildLeaderboardTab(sampleLeaderboard),
          ],
        ),
      ),
    );
  }

  // ================== Leaderboard Tab ==================
  Widget _buildLeaderboardTab(List<ScoreModel> leaderboard) {
    return Column(
      children: [
        if (leaderboard.isNotEmpty)
          _buildTopThree(leaderboard.take(3).toList()),
        const SizedBox(height: 16),
        Expanded(child: _buildLeaderboardList(leaderboard)),
      ],
    );
  }

  // ================== Top 3 Podium ==================
  Widget _buildTopThree(List<ScoreModel> topPlayers) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (topPlayers.length > 1) _buildPodiumPlayer(topPlayers[1], 2, 110),
          if (topPlayers.isNotEmpty) _buildPodiumPlayer(topPlayers[0], 1, 140),
          if (topPlayers.length > 2) _buildPodiumPlayer(topPlayers[2], 3, 90),
        ],
      ),
    );
  }

  Widget _buildPodiumPlayer(ScoreModel player, int rank, double height) {
    final rankColors = [Colors.amber, Colors.grey, Colors.orange.shade800];
    final rankColor = rank <= 3 ? rankColors[rank - 1] : Colors.blue;
    final rankIcon = Icons.emoji_events;

    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: rankColor.withOpacity(0.2),
          child: Text(
            player.displayName[0].toUpperCase(),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: rankColor,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          player.displayName,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          '${player.wins}W ${player.losses}L',
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
        Text(
          '${(player.winRate * 100).toStringAsFixed(1)}%',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: rankColor,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 60,
          height: height,
          decoration: BoxDecoration(
            color: rankColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(rankIcon, color: Colors.white, size: 24),
              Text(
                '#$rank',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ================== Leaderboard List ==================

  Widget _buildLeaderboardList(List<ScoreModel> leaderboard) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: leaderboard.length,
      itemBuilder: (context, index) {
        final player = leaderboard[index];
        final rank = index + 1;
        final rankColor = _getRankColor(rank);

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 3,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: rankColor.withOpacity(0.15),
              child: Text(
                '#$rank',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: rankColor,
                  fontSize: 12,
                ),
              ),
            ),
            title: Text(player.displayName,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${player.totalGames} games played',
                style: TextStyle(color: Colors.grey.shade600)),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('${(player.winRate * 100).toStringAsFixed(1)}%',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: rankColor)),
                Text('${player.wins}W ${player.losses}L ${player.draws}D',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
              ],
            ),
          ),
        );
      },
    );
  }

  // ================== Rank Colors ==================
  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return Colors.amber;
      case 2:
        return Colors.grey;
      case 3:
        return Colors.orange.shade800;
      default:
        return Colors.blue;
    }
  }
}




/*
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../modal/score_modal.dart';

class LeaderboardView extends ConsumerStatefulWidget {
  const LeaderboardView({super.key});

  @override
  ConsumerState<LeaderboardView> createState() => _LeaderboardViewState();
}

class _LeaderboardViewState extends ConsumerState<LeaderboardView>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
        backgroundColor: Colors.indigo.shade600,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'All Time'),
            Tab(text: 'This Month'),
            Tab(text: 'This Week'),
          ],
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.indigo.shade50, Colors.white],
          ),
        ),
        child: TabBarView(
          controller: _tabController,
          children: [
            _buildLeaderboardTab(ref.watch(globalLeaderboardProvider)),
            _buildLeaderboardTab(ref.watch(monthlyLeaderboardProvider)),
            _buildLeaderboardTab(ref.watch(weeklyLeaderboardProvider)),
          ],
        ),
      ),
    );
  }

  Widget _buildLeaderboardTab(AsyncValue<List<ScoreModel>> leaderboardAsync) {
    return leaderboardAsync.when(
      data: (leaderboard) {
        if (leaderboard.isEmpty) {
          return const Center(
            child: Text(
              'No players yet.\nBe the first to play!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          );
        }

        return Column(
          children: [
            if (leaderboard.isNotEmpty)
              _buildTopThree(leaderboard.take(3).toList()),
            const SizedBox(height: 16),
            Expanded(child: _buildLeaderboardList(leaderboard)),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) {
        return Center(child: Text('Error: $error'));
      },
    );
  }

  Widget _buildTopThree(List<ScoreModel> topPlayers) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (topPlayers.length > 1) _buildPodiumPlayer(topPlayers[1], 2, 110),
          if (topPlayers.isNotEmpty) _buildPodiumPlayer(topPlayers[0], 1, 140),
          if (topPlayers.length > 2) _buildPodiumPlayer(topPlayers[2], 3, 90),
        ],
      ),
    );
  }

  Widget _buildPodiumPlayer(ScoreModel player, int rank, double height) {
    final rankColors = [Colors.amber, Colors.grey, Colors.orange.shade800];
    final rankColor = rank <= 3 ? rankColors[rank - 1] : Colors.blue;
    final rankIcon = Icons.emoji_events;

    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: rankColor.withOpacity(0.2),
          child: Text(
            player.displayName[0].toUpperCase(),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: rankColor,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          player.displayName,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          '${player.wins}W ${player.losses}L',
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
        Text(
          '${(player.winRate * 100).toStringAsFixed(1)}%',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: rankColor,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 60,
          height: height,
          decoration: BoxDecoration(
            color: rankColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(rankIcon, color: Colors.white, size: 24),
              Text(
                '#$rank',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLeaderboardList(List<ScoreModel> leaderboard) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: leaderboard.length,
      itemBuilder: (context, index) {
        final player = leaderboard[index];
        final rank = index + 1;
        final rankColor = _getRankColor(rank);

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 3,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: rankColor.withOpacity(0.15),
              child: Text(
                '#$rank',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: rankColor,
                  fontSize: 12,
                ),
              ),
            ),
            title: Text(player.displayName,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${player.totalGames} games played',
                style: TextStyle(color: Colors.grey.shade600)),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('${(player.winRate * 100).toStringAsFixed(1)}%',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: rankColor)),
                Text('${player.wins}W ${player.losses}L ${player.draws}D',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
              ],
            ),
          ),
        );
      },
    );
  }

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return Colors.amber;
      case 2:
        return Colors.grey;
      case 3:
        return Colors.orange.shade800;
      default:
        return Colors.blue;
    }
  }
}
*/
