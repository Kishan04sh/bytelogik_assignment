import 'package:bytelogik_assignment/view/game/online_play_screen.dart';
import 'package:bytelogik_assignment/view/game/play_with_computer_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../resource/SnackBar_Helper.dart';
import '../../view_modal/auth_view_model.dart';
import '../game/local_multiplayer_screen.dart';

/// *******************************************************
/// Main GameScreen widget which uses Riverpod for state management


class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

/// *******************************************************
/// State class for GameScreen handling UI and interactions

class _GameScreenState extends ConsumerState<GameScreen> {
  @override
  Widget build(BuildContext context) {
    // Get the current logged-in user from the provider
    final currentUser = ref.watch(authViewModelProvider).currentUser;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A), // Dark background color
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Top bar with user info and action icons
              buildTopBar(currentUser),

              // Space between top bar and options grid
              SizedBox(height: size.height * 0.05),

              // Grid with game options
              buildOptionsGrid(size),
            ],
          ),
        ),
      ),
    );
  }

  /// *******************************************************
  /// Builds the top bar with user avatar, name, and action icons

  Widget buildTopBar(User? user) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // User avatar and name
        Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: Colors.white,
              backgroundImage: user?.photoURL != null
                  ? NetworkImage(user!.photoURL!)
                  : null,
              child: user?.photoURL == null
                  ? Text(
                user?.displayName?.substring(0, 1).toUpperCase() ?? 'U',
                style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple),
              )
                  : null,
            ),
            const SizedBox(width: 12),
            Text(
              user?.displayName ?? 'Player',
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ],
        ),

        // Action icons (share, favorite, settings)
        // Row(
        //   children: [
        //     buildBottomIcon(Icons.share, () {
        //       debugPrint("Share tapped");
        //     }),
        //     const SizedBox(width: 8),
        //     buildBottomIcon(Icons.favorite, () {
        //       debugPrint("Favorite tapped");
        //     }),
        //     const SizedBox(width: 8),
        //     buildBottomIcon(Icons.settings, () {
        //       debugPrint("Settings tapped");
        //     }),
        //   ],
        // ),
      ],
    );
  }

  /// *******************************************************
  /// Builds the grid containing different game play options

  Widget buildOptionsGrid(Size size) {
    return Expanded(
      child: GridView.count(
        physics: const NeverScrollableScrollPhysics(), // Disable scroll
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.0, // Square cards
        children: [
          buildOptionCard(Icons.smart_toy, "PLAY WITH COMPUTER", () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const PlayWithComputerScreen()),
            );
          }),


          buildOptionCard(Icons.public, "PLAY ONLINE", () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const OnlinePlayScreen()),
            );
          }),


          buildOptionCard(Icons.grid_on, "LOCAL MULTIPLAYER", () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LocalMultiplayerScreen()),
            );
          }),

          buildOptionCard(Icons.favorite, "PLAY WITH FRIENDS", () {
            debugPrint("Play with Friends tapped");
            SnackBarHelper.showError("Not Available");
          }),

        ],
      ),
    );
  }

  /// *******************************************************
  /// Builds each individual option card with icon and title

  Widget buildOptionCard(IconData icon, String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1B263B),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 48),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  /// *******************************************************
  /// Builds each circular icon in the top bar with onTap functionality

  Widget buildBottomIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        backgroundColor: Colors.white30,
        radius: 20,
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }

/// *******************************************************

}
