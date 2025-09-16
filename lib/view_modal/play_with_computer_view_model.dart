// import 'dart:math';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../modal/game_modal.dart';
// import 'auth_view_model.dart';
// import 'package:bytelogik_assignment/services/game_services.dart';
//
// final playWithComputerProvider = StateNotifierProvider<PlayWithComputerViewModel, GameModel>(
//       (ref) => PlayWithComputerViewModel(ref),
// );
//
// class PlayWithComputerViewModel extends StateNotifier<GameModel> {
//   final Ref ref;
//   final GameServices _firestore = GameServices();
//
//   PlayWithComputerViewModel(this.ref) : super(GameModel.initial());
//
//   void playerMove(int index) {
//     if (state.board[index] == '' && !isGameOver()) {
//       final newBoard = List<String>.from(state.board);
//       newBoard[index] = state.playerSymbol;
//       state = state.copyWith(board: newBoard);
//
//       if (checkWin(state.playerSymbol)) {
//         handleGameOver(state.playerSymbol);
//       } else if (checkDraw()) {
//         handleGameOver('Draw');
//       } else {
//         state = state.copyWith(currentPlayer: state.computerSymbol);
//         _computerMove();
//       }
//     }
//   }
//
//   Future<void> _computerMove() async {
//     await Future.delayed(const Duration(milliseconds: 500));
//     if (isGameOver()) return;
//
//     final emptyIndexes = <int>[];
//     for (int i = 0; i < state.board.length; i++) {
//       if (state.board[i] == '') emptyIndexes.add(i);
//     }
//
//     if (emptyIndexes.isNotEmpty) {
//       final random = Random();
//       final chosen = emptyIndexes[random.nextInt(emptyIndexes.length)];
//       final newBoard = List<String>.from(state.board);
//       newBoard[chosen] = state.computerSymbol;
//       state = state.copyWith(board: newBoard);
//
//       if (checkWin(state.computerSymbol)) {
//         handleGameOver(state.computerSymbol);
//       } else if (checkDraw()) {
//         handleGameOver('Draw');
//       } else {
//         state = state.copyWith(currentPlayer: state.playerSymbol);
//       }
//     }
//   }
//
//   bool checkWin(String player) {
//     const winPatterns = [
//       [0, 1, 2],
//       [3, 4, 5],
//       [6, 7, 8],
//       [0, 3, 6],
//       [1, 4, 7],
//       [2, 5, 8],
//       [0, 4, 8],
//       [2, 4, 6],
//     ];
//
//     for (var pattern in winPatterns) {
//       if (pattern.every((index) => state.board[index] == player)) {
//         state = state.copyWith(winnerIndexes: pattern);
//         return true;
//       }
//     }
//     return false;
//   }
//
//   bool checkDraw() {
//     return state.board.every((cell) => cell != '') &&
//         !checkWin(state.playerSymbol) &&
//         !checkWin(state.computerSymbol);
//   }
//
//   bool isGameOver() {
//     return state.winnerIndexes.isNotEmpty || checkDraw();
//   }
//
//   Future<void> handleGameOver(String result) async {
//     final user = ref.read(authViewModelProvider).currentUser;
//     if (user != null) {
//       if (result == state.playerSymbol) {
//         await _firestore.updateResult(user.uid, wins: 1);
//       } else if (result == state.computerSymbol) {
//         await _firestore.updateResult(user.uid, losses: 1);
//       } else {
//         await _firestore.updateResult(user.uid, draws: 1);
//       }
//     }
//     state = state.copyWith(gameOver: true, result: result);
//   }
//
//   void resetGame({String playerFirstSymbol = 'X'}) {
//     state = GameModel.initial(playerFirstSymbol: playerFirstSymbol);
//   }
// }



import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modal/game_modal.dart';
import 'auth_view_model.dart';
import 'package:bytelogik_assignment/services/game_services.dart';

final playWithComputerProvider = StateNotifierProvider<PlayWithComputerViewModel, GameModel>(
      (ref) => PlayWithComputerViewModel(ref),
);

class PlayWithComputerViewModel extends StateNotifier<GameModel> {
  final Ref ref;
  final GameServices _firestore = GameServices();

  PlayWithComputerViewModel(this.ref) : super(GameModel.initial());

  /// Player makes a move
  void playerMove(int index) {
    if (state.board[index] == '' && !isGameOver()) {
      _makeMove(index, state.playerSymbol);
      if (!isGameOver()) {
        state = state.copyWith(currentPlayer: state.computerSymbol);
        _computerMove();
      }
    }
  }

  /// Computer move with immediate win/block + minimax
  Future<void> _computerMove() async {
    if (isGameOver()) return;

    await Future.delayed(const Duration(milliseconds: 200));

    final newBoard = List<String>.from(state.board);
    int move = -1;

    // 1️⃣ Try to win immediately
    move = _findImmediateWinOrBlock(newBoard, state.computerSymbol);

    // 2️⃣ Block player if they can win next
    if (move == -1) move = _findImmediateWinOrBlock(newBoard, state.playerSymbol);

    // 3️⃣ Use Minimax for best move
    if (move == -1) move = _findBestMove(newBoard, state.computerSymbol);

    _makeMove(move, state.computerSymbol);
  }

  /// Make move and check game status
  void _makeMove(int index, String symbol) {
    final newBoard = List<String>.from(state.board);
    newBoard[index] = symbol;
    state = state.copyWith(board: newBoard);

    // Check win or draw
    if (checkWin(symbol)) {
      handleGameOver(symbol); // someone won
    } else if (state.board.every((cell) => cell != '')) {
      handleGameOver('Draw'); // draw condition
    } else {
      // switch current player
      state = state.copyWith(
          currentPlayer: symbol == state.playerSymbol
              ? state.computerSymbol
              : state.playerSymbol);
    }
  }

  /// Immediate win or block
  int _findImmediateWinOrBlock(List<String> board, String symbol) {
    const winPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var pattern in winPatterns) {
      final values = pattern.map((i) => board[i]).toList();
      if (values.where((v) => v == symbol).length == 2 &&
          values.contains('')) {
        return pattern[values.indexOf('')]; // return empty spot
      }
    }
    return -1;
  }

  /// Check if player won
  bool checkWin(String player) {
    const winPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var pattern in winPatterns) {
      if (pattern.every((index) => state.board[index] == player)) {
        state = state.copyWith(winnerIndexes: pattern);
        return true;
      }
    }
    return false;
  }

  bool isGameOver() {
    return state.winnerIndexes.isNotEmpty || state.board.every((cell) => cell != '');
  }

  /// Minimax algorithm
  int _findBestMove(List<String> board, String aiSymbol) {
    int bestScore = -1000;
    int move = -1;

    for (int i = 0; i < board.length; i++) {
      if (board[i] == '') {
        board[i] = aiSymbol;
        int score = _minimax(board, 0, false, aiSymbol, _opponent(aiSymbol));
        board[i] = '';
        if (score > bestScore) {
          bestScore = score;
          move = i;
        }
      }
    }

    return move;
  }

  int _minimax(List<String> board, int depth, bool isMaximizing, String ai, String player) {
    if (_hasWon(board, ai)) return 10 - depth;
    if (_hasWon(board, player)) return depth - 10;
    if (board.every((cell) => cell != '')) return 0;

    if (isMaximizing) {
      int bestScore = -1000;
      for (int i = 0; i < board.length; i++) {
        if (board[i] == '') {
          board[i] = ai;
          bestScore = max(bestScore, _minimax(board, depth + 1, false, ai, player));
          board[i] = '';
        }
      }
      return bestScore;
    } else {
      int bestScore = 1000;
      for (int i = 0; i < board.length; i++) {
        if (board[i] == '') {
          board[i] = player;
          bestScore = min(bestScore, _minimax(board, depth + 1, true, ai, player));
          board[i] = '';
        }
      }
      return bestScore;
    }
  }

  bool _hasWon(List<String> board, String player) {
    const winPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var pattern in winPatterns) {
      if (pattern.every((i) => board[i] == player)) return true;
    }
    return false;
  }

  String _opponent(String symbol) => symbol == 'X' ? 'O' : 'X';

  /// ******************************************************************

  Future<void> handleGameOver(String result) async {
    final user = ref.read(authViewModelProvider).currentUser;
    if (user != null) {
      if (result == state.playerSymbol) {
        await _firestore.updateResult(user.uid, wins: 1);
      } else if (result == state.computerSymbol) {
        await _firestore.updateResult(user.uid, losses: 1);
      } else {
        await _firestore.updateResult(user.uid, draws: 1);
      }
    }
    state = state.copyWith(gameOver: true, result: result);
  }

  void resetGame({String playerFirstSymbol = 'X'}) {
    state = GameModel.initial(playerFirstSymbol: playerFirstSymbol);
  }
}
