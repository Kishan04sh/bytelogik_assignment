import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modal/mutiplayer_game_model.dart';

final localMultiplayerProvider = StateNotifierProvider<
    LocalMultiplayerNotifier, MultiplayerGameModel>(
      (ref) => LocalMultiplayerNotifier(),
);

class LocalMultiplayerNotifier
    extends StateNotifier<MultiplayerGameModel> {
  LocalMultiplayerNotifier()
      : super(MultiplayerGameModel(board: List.filled(9, '')));

  void makeMove(int index) {
    if (state.board[index] != '' || state.gameOver) return;

    List<String> updatedBoard = List.from(state.board);
    updatedBoard[index] = state.currentPlayer;

    final winnerInfo = _checkWinner(updatedBoard);
    if (winnerInfo != null) {
      int p1Score = state.player1Score;
      int p2Score = state.player2Score;
      if (winnerInfo['symbol'] == state.player1Symbol) {
        p1Score++;
      } else if (winnerInfo['symbol'] == state.player2Symbol) {
        p2Score++;
      }

      state = state.copyWith(
        board: updatedBoard,
        gameOver: true,
        result: winnerInfo['symbol'],
        winnerIndexes: winnerInfo['indexes'],
        player1Score: p1Score,
        player2Score: p2Score,
      );
    } else if (!updatedBoard.contains('')) {
      state = state.copyWith(
        board: updatedBoard,
        gameOver: true,
        result: 'Draw',
        winnerIndexes: [],
      );
    } else {
      state = state.copyWith(
        board: updatedBoard,
        currentPlayer: state.currentPlayer == state.player1Symbol
            ? state.player2Symbol
            : state.player1Symbol,
      );
    }
  }

  void resetGame() {
    state = state.copyWith(
      board: List.filled(9, ''),
      gameOver: false,
      winnerIndexes: [],
      result: '',
      currentPlayer: state.player1Symbol,
    );
  }

  Map<String, dynamic>? _checkWinner(List<String> board) {
    List<List<int>> winningPositions = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var pos in winningPositions) {
      String first = board[pos[0]];
      if (first != '' && first == board[pos[1]] && first == board[pos[2]]) {
        return {'symbol': first, 'indexes': pos};
      }
    }
    return null;
  }
}
