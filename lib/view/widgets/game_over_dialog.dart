

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../view_modal/local_multiplayer_view_modal.dart';
import '../../view_modal/play_with_computer_view_model.dart';
import '../home/home_screen.dart';

class GameOverDialog extends ConsumerWidget {
  final String winnerSymbol;
  final String playerSymbol;
  final String? userName;
  final String? userPhoto;

  const GameOverDialog({
    super.key,
    required this.winnerSymbol,
    required this.playerSymbol,
    this.userName,
    this.userPhoto,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String message;
    IconData icon;
    Color color;

    if (winnerSymbol == playerSymbol) {
      message = "You won!";
      icon = Icons.emoji_events;
      color = Colors.greenAccent;
    } else if (winnerSymbol == 'Draw') {
      message = "It's a draw!";
      icon = Icons.sentiment_neutral;
      color = Colors.orangeAccent;
    } else {
      message = "You lost...";
      icon = Icons.sentiment_dissatisfied;
      color = Colors.redAccent;
    }

    return Scaffold(
      backgroundColor: Colors.black54,
      body: Center(
        child: AnimatedScale(
          duration: const Duration(milliseconds: 300),
          scale: 1,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blueGrey.shade900, Colors.blueGrey.shade700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.5),
                  blurRadius: 15,
                  spreadRadius: 2,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Close Button
                Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white24,
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(6),
                      child: const Icon(Icons.close, color: Colors.white, size: 24),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // User Avatar
                if (userName != null)
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white24,
                    backgroundImage: userPhoto != null ? NetworkImage(userPhoto!) : null,
                    child: userPhoto == null
                        ? Text(
                      userName![0].toUpperCase(),
                      style: const TextStyle(
                          fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
                    )
                        : null,
                  ),
                if (userName != null) const SizedBox(height: 16),

                // Animated Icon
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0.7, end: 1.0),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.elasticOut,
                  builder: (context, scale, child) {
                    return Transform.scale(
                      scale: scale,
                      child: Icon(icon, size: 80, color: color),
                    );
                  },
                ),

                const SizedBox(height: 20),

                // Result Message
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: color, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                ),

                const SizedBox(height: 24),

                // Play Again Button
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    shadowColor: Colors.black54,
                    elevation: 6,
                  ),
                  onPressed: () {
                    ref.read(localMultiplayerProvider.notifier).resetGame();
                    ref.read(playWithComputerProvider.notifier).resetGame();
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.replay, color: Colors.white),
                  label: const Text(
                    "Play Again",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 24),

              /// Quit Game button
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    shadowColor: Colors.black54,
                    elevation: 6,
                  ),
                  onPressed: () {
                    // Reset the game
                    ref.read(playWithComputerProvider.notifier).resetGame();
                    ref.read(localMultiplayerProvider.notifier).resetGame();
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(), // HomeScreen with _currentIndex = 0
                      ),
                          (Route<dynamic> route) => false,
                    );
                  },
                  icon: const Icon(Icons.close, color: Colors.white),
                  label: const Text(
                    "Quit Game",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Colors.white),
                  ),
                ),



              ],
            ),
          ),
        ),
      ),
    );
  }
}
