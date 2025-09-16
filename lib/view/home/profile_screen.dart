//
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../view_modal/auth_view_model.dart';
//
//
// class ProfileView extends ConsumerWidget {
//   const ProfileView({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final currentUser = ref.watch(authViewModelProvider).currentUser;
//
//     // final userScore = ref.watch(userScoreProvider);
//     // final gameHistory = ref.watch(
//     //   scoreServiceProvider.select((service) => service.getUserGameHistory()),
//     // );
//
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         title: const Text('Profile',style: TextStyle(color: Colors.white,
//             fontSize: 18,fontWeight: FontWeight.w600),),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout, color: Colors.white),
//             onPressed: () => _showSignOutDialog(context, ref),
//           ),
//         ],
//       ),
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 _buildUserCard(currentUser),
//                 const SizedBox(height: 24),
//                // _buildStatsSection(userScore),
//                //  const SizedBox(height: 24),
//                 //_buildGameHistorySection(gameHistory, currentUser),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildUserCard(User? user) {
//     return Container(
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.white.withOpacity(0.15), Colors.white.withOpacity(0.05)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(24),
//         border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
//       ),
//       child: Column(
//         children: [
//           CircleAvatar(
//             radius: 50,
//             backgroundColor: Colors.white,
//             backgroundImage: user?.photoURL != null ? NetworkImage(user!.photoURL!) : null,
//             child: user?.photoURL == null
//                 ? Text(
//               user?.displayName?.substring(0, 1).toUpperCase() ?? 'U',
//               style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.deepPurple),
//             )
//                 : null,
//           ),
//           const SizedBox(height: 16),
//           Text(
//             user?.displayName ?? 'Player',
//             style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             user?.email ?? '',
//             style: const TextStyle(fontSize: 14, color: Colors.white70),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildStatsSection(AsyncValue userScore) {
//     return userScore.when(
//       data: (score) {
//         if (score == null) return const SizedBox.shrink();
//         return Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             _buildStatCard('Wins', score.wins.toString(), Colors.green),
//             _buildStatCard('Losses', score.losses.toString(), Colors.red),
//             _buildStatCard('Draws', score.draws.toString(), Colors.orange),
//             _buildStatCard('Win Rate', '${(score.winRate * 100).toStringAsFixed(1)}%', Colors.blueAccent),
//           ],
//         );
//       },
//       loading: () => const Center(child: CircularProgressIndicator(color: Colors.white)),
//       error: (e, _) => Text('Error: $e', style: const TextStyle(color: Colors.white)),
//     );
//   }
//
//   Widget _buildStatCard(String title, String value, Color color) {
//     return Expanded(
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 4),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.15),
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: Colors.white.withOpacity(0.2)),
//         ),
//         child: Column(
//           children: [
//             Text(
//               value,
//               style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 4),
//             Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12)),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Widget _buildGameHistorySection(Stream<List<GameModel>> gameHistoryStream, User? currentUser) {
//   //   return Column(
//   //     crossAxisAlignment: CrossAxisAlignment.start,
//   //     children: [
//   //       const Text('Recent Games', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
//   //       const SizedBox(height: 12),
//   //       StreamBuilder<List<GameModel>>(
//   //         stream: gameHistoryStream,
//   //         builder: (context, snapshot) {
//   //           if (snapshot.connectionState == ConnectionState.waiting) {
//   //             return const Center(child: CircularProgressIndicator(color: Colors.white));
//   //           }
//   //           if (!snapshot.hasData || snapshot.data!.isEmpty) {
//   //             return const Center(
//   //               child: Text('No games yet.\nStart playing to see history!', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
//   //             );
//   //           }
//   //           final games = snapshot.data!;
//   //           return ListView.builder(
//   //             shrinkWrap: true,
//   //             physics: const NeverScrollableScrollPhysics(),
//   //             itemCount: games.length,
//   //             itemBuilder: (context, index) => _buildGameCard(games[index], currentUser),
//   //           );
//   //         },
//   //       ),
//   //     ],
//   //   );
//   // }
//
//   // Widget _buildGameCard(GameModel game, User? currentUser) {
//   //   final isWinner = game.winnerId == currentUser?.uid;
//   //   final isDraw = game.winnerId == null;
//   //   final opponentName = game.player1Id == currentUser?.uid ? game.player2Name ?? 'Unknown' : game.player1Name;
//   //   Color resultColor = isDraw ? Colors.orange : isWinner ? Colors.green : Colors.red;
//   //   String resultText = isDraw ? 'Draw' : isWinner ? 'Win' : 'Loss';
//   //
//   //   return Card(
//   //     margin: const EdgeInsets.symmetric(vertical: 6),
//   //     color: Colors.white.withOpacity(0.15),
//   //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//   //     child: ListTile(
//   //       leading: CircleAvatar(
//   //         backgroundColor: resultColor.withOpacity(0.3),
//   //         child: Icon(isDraw ? Icons.remove : isWinner ? Icons.check : Icons.close, color: resultColor),
//   //       ),
//   //       title: Text('vs $opponentName', style: const TextStyle(color: Colors.white)),
//   //       subtitle: Text(game.completedAt != null ? _formatDate(game.completedAt!) : 'In progress', style: const TextStyle(color: Colors.white70, fontSize: 12)),
//   //       trailing: Container(
//   //         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//   //         decoration: BoxDecoration(
//   //           color: resultColor.withOpacity(0.25),
//   //           borderRadius: BorderRadius.circular(12),
//   //         ),
//   //         child: Text(resultText, style: TextStyle(color: resultColor, fontWeight: FontWeight.bold)),
//   //       ),
//   //     ),
//   //   );
//   // }
//
//   String _formatDate(DateTime dateTime) {
//     final now = DateTime.now();
//     final diff = now.difference(dateTime);
//     if (diff.inDays > 7) return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
//     if (diff.inDays > 0) return '${diff.inDays}d ago';
//     if (diff.inHours > 0) return '${diff.inHours}h ago';
//     if (diff.inMinutes > 0) return '${diff.inMinutes}m ago';
//     return 'Just now';
//   }
//
//   void _showSignOutDialog(BuildContext context, WidgetRef ref) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text('Sign Out'),
//         content: const Text('Are you sure you want to sign out?'),
//         actions: [
//           TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
//             onPressed: () {
//               ref.read(authViewModelProvider).handleSignOut();
//             },
//             child: const Text('Sign Out',style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600,fontSize: 14),),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../modal/user_modal.dart';
import '../../view_modal/auth_view_model.dart';
// import 'dart:math' as math;

class ProfileView extends ConsumerWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authViewModelProvider).currentUserModel;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Profile",
          style: TextStyle(
              color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () => _showSignOutDialog(context, ref),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: user == null
              ? const Center(
              child: CircularProgressIndicator(color: Colors.white))
              : SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildProfileCard(user),
                const SizedBox(height: 30),
                _buildStatsSection(user),
                const SizedBox(height: 30),
                _buildExtraDetails(user),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Modern profile card with neumorphic effect
  Widget _buildProfileCard(UserModel user) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white.withOpacity(0.15), Colors.white.withOpacity(0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withOpacity(0.25), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 55,
            backgroundColor: Colors.white,
            backgroundImage:
            user.photoUrl != null ? NetworkImage(user.photoUrl!) : null,
            child: user.photoUrl == null
                ? Text(
              user.displayName[0].toUpperCase(),
              style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple),
            )
                : null,
          ),
          const SizedBox(height: 16),
          Text(
            user.displayName,
            style: const TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            user.email,
            style: const TextStyle(fontSize: 14, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  /// Stats section with animated circular win rate
  Widget _buildStatsSection(UserModel user) {
   // final totalGames = user.wins + user.losses + user.draws;
   // final winRate = totalGames == 0 ? 0.0 : user.wins / totalGames;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatCard('Wins', user.wins.toString(), Colors.greenAccent),
        _buildStatCard('Losses', user.losses.toString(), Colors.redAccent),
        _buildStatCard('Draws', user.draws.toString(), Colors.orangeAccent),
        // _buildCircularWinRate(winRate),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                  color: color, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  /// Circular animated win rate
  // Widget _buildCircularWinRate(double rate) {
  //   return Expanded(
  //     child: Container(
  //       margin: const EdgeInsets.symmetric(horizontal: 6),
  //       padding: const EdgeInsets.all(12),
  //       decoration: BoxDecoration(
  //         color: Colors.white.withOpacity(0.15),
  //         borderRadius: BorderRadius.circular(18),
  //         border: Border.all(color: Colors.white.withOpacity(0.2)),
  //       ),
  //       child: Column(
  //         children: [
  //           TweenAnimationBuilder<double>(
  //             tween: Tween(begin: 0, end: rate),
  //             duration: const Duration(seconds: 1),
  //             builder: (context, value, _) {
  //               return Stack(
  //                 alignment: Alignment.center,
  //                 children: [
  //                   SizedBox(
  //                     height: 50,
  //                     width: 50,
  //                     child: CircularProgressIndicator(
  //                       value: value,
  //                       color: Colors.blueAccent,
  //                       backgroundColor: Colors.white24,
  //                       strokeWidth: 5,
  //                     ),
  //                   ),
  //                   Text(
  //                     "${(value * 100).toStringAsFixed(1)}%",
  //                     style: const TextStyle(
  //                         color: Colors.blueAccent, fontWeight: FontWeight.bold),
  //                   ),
  //                 ],
  //               );
  //             },
  //           ),
  //           const SizedBox(height: 6),
  //           const Text(
  //             'Win Rate',
  //             style: TextStyle(color: Colors.white70, fontSize: 12),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }



  Widget _buildExtraDetails(UserModel user) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Account Details",
            style: TextStyle(
                color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Divider(color: Colors.white24, thickness: 1.2),
          _buildDetailRow("User ID", user.id),
          _buildDetailRow("Created At", _formatDate(user.createdAt)),
          _buildDetailRow("Last Seen", _formatDate(user.lastSeen)),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.white70, fontSize: 14)),
          Text(value,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  String _formatDate(DateTime dateTime) =>
      "${dateTime.day}/${dateTime.month}/${dateTime.year}";

  void _showSignOutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey.shade900,
        title: const Text('Sign Out', style: TextStyle(color: Colors.white)),
        content: const Text('Are you sure you want to sign out?',
            style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.white))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              ref.read(authViewModelProvider).handleSignOut();
              Navigator.pop(context);
            },
            child: const Text(
              'Sign Out',
              style: TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
