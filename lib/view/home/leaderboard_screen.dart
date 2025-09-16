import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../modal/user_modal.dart';
import '../../view_modal/leaderboard_view_model.dart';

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
    final state = ref.watch(leaderboardViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
        backgroundColor: Colors.indigo.shade700,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.amber,
          labelColor: Colors.amber,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'All Time'),
            Tab(text: 'This Month'),
            Tab(text: 'This Week'),
          ],
        ),
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : state.error != null
          ? Center(
        child: Text(
          state.error!,
          style: const TextStyle(color: Colors.red, fontSize: 16),
        ),
      )
          : TabBarView(
        controller: _tabController,
        children: [
          _buildLeaderboardTab(state.users),
          _buildLeaderboardTab(state.users),
          _buildLeaderboardTab(state.users),
        ],
      ),
    );
  }

  Widget _buildLeaderboardTab(List<UserModel> leaderboard) {
    return Column(
      children: [
        if (leaderboard.isNotEmpty) _buildTopThree(leaderboard.take(3).toList()),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: leaderboard.length,
            itemBuilder: (context, index) => _buildPlayerCard(leaderboard[index], index + 1),
          ),
        ),
      ],
    );
  }

  Widget _buildTopThree(List<UserModel> topPlayers) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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

  Widget _buildPodiumPlayer(UserModel player, int rank, double height) {
    final rankColors = [Colors.amber, Colors.grey, Colors.orange.shade800];
    final rankColor = rank <= 3 ? rankColors[rank - 1] : Colors.blue;
    const rankIcon = Icons.emoji_events;

    double winRate = (player.wins + player.losses + player.draws) > 0
        ? player.wins / (player.wins + player.losses + player.draws)
        : 0;

    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: rankColor.withOpacity(0.2),
          child: Text(
            player.displayName[0].toUpperCase(),
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: rankColor),
          ),
        ),
        const SizedBox(height: 6),
        Text(player.displayName,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            maxLines: 1,
            overflow: TextOverflow.ellipsis),
        Text('${player.wins}W ${player.losses}L',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
        Text('${(winRate * 100).toStringAsFixed(1)}%',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: rankColor)),
        const SizedBox(height: 6),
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
              const Icon(rankIcon, color: Colors.white, size: 24),
              Text('#$rank',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPlayerCard(UserModel player, int rank) {
    final rankColor = _getRankColor(rank);
    double winRate = (player.wins + player.losses + player.draws) > 0
        ? player.wins / (player.wins + player.losses + player.draws)
        : 0;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: rankColor.withOpacity(0.15),
          child: Text(
            '#$rank',
            style: TextStyle(fontWeight: FontWeight.bold, color: rankColor, fontSize: 12),
          ),
        ),
        title: Text(player.displayName, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${player.wins + player.losses + player.draws} games played',
            style: TextStyle(color: Colors.grey.shade600)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('${(winRate * 100).toStringAsFixed(1)}%',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: rankColor)),
            Text('${player.wins}W ${player.losses}L ${player.draws}D',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
          ],
        ),
      ),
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
