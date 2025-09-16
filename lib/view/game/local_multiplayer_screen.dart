import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../modal/mutiplayer_game_model.dart';
import '../../view_modal/local_multiplayer_view_modal.dart';
import '../widgets/game_over_dialog.dart';

class LocalMultiplayerScreen extends ConsumerStatefulWidget {
  const LocalMultiplayerScreen({super.key});

  @override
  ConsumerState<LocalMultiplayerScreen> createState() => _LocalMultiplayerScreenState();
}

class _LocalMultiplayerScreenState
    extends ConsumerState<LocalMultiplayerScreen> {
  @override
  Widget build(BuildContext context) {
    final game = ref.watch(localMultiplayerProvider);

    // Listen for game over
    ref.listen<MultiplayerGameModel>(localMultiplayerProvider, (previous, next) {
      if (next.gameOver && previous?.gameOver != next.gameOver) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          // Determine winner info
          String? winnerName;
          String? winnerPhoto; // optional, null for now

          if (next.result == next.player1Symbol) {
            winnerName = "Player 1";
            winnerPhoto = null; // agar Player1 ka photo ho to yahan pass kare
          } else if (next.result == next.player2Symbol) {
            winnerName = "Player 2";
            winnerPhoto = null; // agar Player2 ka photo ho to yahan pass kare
          } else {
            winnerName = null; // Draw
            winnerPhoto = null;
          }

          showGeneralDialog(
            context: context,
            barrierLabel: "GameOver",
            barrierDismissible: false,
            barrierColor: Colors.black54,
            transitionDuration: const Duration(milliseconds: 250),
            pageBuilder: (context, anim1, anim2) {
              return GameOverDialog(
                winnerSymbol: next.result,         // X, O, ya Draw
                playerSymbol: next.currentPlayer,  // Current player ka symbol
                userName: winnerName,              // Player 1 ya Player 2 ya null
                userPhoto: winnerPhoto,            // optional
              );
            },
            transitionBuilder: (context, anim1, anim2, child) {
              return Transform.scale(
                scale: anim1.value,
                child: Opacity(
                  opacity: anim1.value,
                  child: child,
                ),
              );
            },
          );
        });
      }
    });


    return WillPopScope(
      onWillPop: () async {
        ref.read(localMultiplayerProvider.notifier).resetGame();
        return true;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0D1B2A),
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 12),
              buildQuitButton(game),
              const SizedBox(height: 12),
              buildScoreIndicator(game),
              const SizedBox(height: 26),
              Expanded(child: buildBoard(game)),
              const SizedBox(height: 16),
              buildTurnIndicator(game),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildQuitButton(game) {
    return Align(
      alignment: Alignment.topRight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ElevatedButton.icon(
          onPressed: () {
            ref.read(localMultiplayerProvider.notifier).resetGame();
            Navigator.of(context).pop();
          },
          icon: const Icon(Icons.exit_to_app, size: 20),
          label: const Text(
            "Quit Game",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            foregroundColor: Colors.white,
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          ),
        ),
      ),
    );
  }

  Widget buildScoreIndicator(game) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        buildPlayerScore("Player 1", game.player1Symbol, game.player1Score,
            Colors.blueAccent),
        const SizedBox(width: 24),
        buildPlayerScore("Player 2", game.player2Symbol, game.player2Score,
            Colors.orangeAccent),
      ],
    );
  }

  Widget buildPlayerScore(
      String name, String symbol, int score, Color color) {
    return Column(
      children: [
        Text(name,
            style: const TextStyle(color: Colors.white70, fontSize: 14)),
        const SizedBox(height: 4),
        CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Text(symbol,
              style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 4),
        Text(score.toString(),
            style:
            TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget buildBoard(game) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: 9,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        bool isWinnerCell = game.winnerIndexes.contains(index);
        Color cellColor = isWinnerCell
            ? Colors.greenAccent.withOpacity(0.7)
            : const Color(0xFF1B263B);

        return GestureDetector(
          onTap: () {
            if (!game.gameOver && game.board[index] == '') {
              ref.read(localMultiplayerProvider.notifier).makeMove(index);
            }
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              color: cellColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Text(
                  game.board[index],
                  key: ValueKey(game.board[index]),
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 52,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildTurnIndicator(game) {
    return Text(
      "${game.currentPlayer == game.player1Symbol ? "Player 1" : "Player 2"}'s Turn (${game.currentPlayer})",
      style: const TextStyle(
          color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}
