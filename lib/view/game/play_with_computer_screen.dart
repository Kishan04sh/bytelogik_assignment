
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../modal/game_modal.dart';
import '../../view_modal/auth_view_model.dart';
import '../../view_modal/play_with_computer_view_model.dart';
import '../widgets/game_over_dialog.dart';

class PlayWithComputerScreen extends ConsumerStatefulWidget {
  const PlayWithComputerScreen({super.key});

  @override
  ConsumerState<PlayWithComputerScreen> createState() => _PlayWithComputerScreenState();
}

class _PlayWithComputerScreenState extends ConsumerState<PlayWithComputerScreen> {
  @override
  Widget build(BuildContext context) {
    final game = ref.watch(playWithComputerProvider);
    final user = ref.watch(authViewModelProvider).currentUser;

    // Listen for game over
    ref.listen<GameModel>(playWithComputerProvider, (previous, next) {
      if (next.gameOver && previous?.gameOver != next.gameOver) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showGeneralDialog(
            context: context,
            barrierLabel: "GameOver",
            barrierDismissible: false,
            barrierColor: Colors.black54,
            transitionDuration: const Duration(milliseconds: 250),
            pageBuilder: (context, anim1, anim2) {
              return GameOverDialog(
                winnerSymbol: next.result,
                playerSymbol: game.playerSymbol,
                userName: user?.displayName,
                userPhoto: user?.photoURL,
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
        /// Reset game before popping
        ref.read(playWithComputerProvider.notifier).resetGame(playerFirstSymbol: game.playerSymbol);
        return true; // allow pop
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
              const SizedBox(height: 10),
              buildPlayerInfo(game),
              const SizedBox(height: 26),
              Expanded(child: buildBoard(game)),
              const SizedBox(height: 16),
              buildUserFooter(user, game),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  /// Quit Button with modern UI
  Widget buildQuitButton(game) {
    return Align(
      alignment: Alignment.topRight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ElevatedButton.icon(
          onPressed: () {
            ref.read(playWithComputerProvider.notifier)
                .resetGame(playerFirstSymbol: game.playerSymbol);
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

  /// Circular score indicator at the top
  Widget buildScoreIndicator(game) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        bool isWinnerCell = game.winnerIndexes.contains(index);
        Color color = Colors.transparent;
        if (isWinnerCell) {
          if (game.result == game.playerSymbol) {
            color = Colors.greenAccent;
          } else if (game.result == game.computerSymbol) {
            color = Colors.redAccent;
          } else {
            color = Colors.orangeAccent;
          }
        }
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 3),
            color: color,
          ),
        );
      }),
    );
  }

  /// Player info card (You vs Computer)
  Widget buildPlayerInfo(game) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1B263B),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          buildPlayer("Computer", game.computerSymbol, Colors.orangeAccent),
          buildPlayer("You", game.playerSymbol, Colors.blueAccent),
        ],
      ),
    );
  }

  /// Individual player info
  Widget buildPlayer(String name, String symbol, Color color) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.2),
          ),
          padding: const EdgeInsets.all(10),
          child: Icon(
            name == "Computer" ? Icons.smart_toy : Icons.person,
            color: color,
            size: 28,
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16)),
            Text(symbol, style: const TextStyle(color: Colors.white70, fontSize: 14)),
          ],
        ),
      ],
    );
  }

  /// Tic Tac Toe board with smooth animations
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
        Color cellColor;
        if (isWinnerCell) {
          if (game.result == game.playerSymbol) {
            cellColor = Colors.greenAccent.withOpacity(0.7);
          } else if (game.result == game.computerSymbol) {
            cellColor = Colors.redAccent.withOpacity(0.7);
          } else {
            cellColor = Colors.orangeAccent.withOpacity(0.7);
          }
        } else {
          cellColor = const Color(0xFF1B263B);
        }

        return GestureDetector(
          onTap: () {
            if (!game.gameOver) {
              ref.read(playWithComputerProvider.notifier).playerMove(index);
            }
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              color: cellColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: cellColor.withOpacity(0.5),
                  blurRadius: 6,
                  spreadRadius: 1,
                ),
              ],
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

  /// Footer showing player info
  Widget buildUserFooter(user, game) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1B263B),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundImage:
            user?.photoURL != null ? NetworkImage(user!.photoURL!) : null,
            radius: 22,
            backgroundColor: Colors.white,
            child: user?.photoURL == null
                ? Text(
              user?.displayName?.substring(0, 1).toUpperCase() ?? 'U',
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Colors.deepPurple),
            )
                : null,
          ),
          const SizedBox(width: 14),
          Text(
            "You (${game.playerSymbol})",
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(width: 14),
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.redAccent, width: 3),
            ),
            alignment: Alignment.center,
            child: Text(
              game.playerSymbol,
              style: const TextStyle(
                  color: Colors.redAccent, fontWeight: FontWeight.bold ),
            ),
          ),
        ],
      ),
    );
  }


}
