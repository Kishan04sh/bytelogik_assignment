class GameModel {
  final List<String> board;
  final List<int> winnerIndexes;
  final bool gameOver;
  final String result;
  final String currentPlayer;
  final String playerSymbol;
  final String computerSymbol;

  GameModel({
    required this.board,
    required this.winnerIndexes,
    required this.gameOver,
    required this.result,
    required this.currentPlayer,
    required this.playerSymbol,
    required this.computerSymbol,
  });

  factory GameModel.initial({String playerFirstSymbol = 'X'}) => GameModel(
    board: List.filled(9, ''),
    winnerIndexes: [],
    gameOver: false,
    result: '',
    currentPlayer: playerFirstSymbol,
    playerSymbol: playerFirstSymbol,
    computerSymbol: playerFirstSymbol == 'X' ? 'O' : 'X',
  );

  GameModel copyWith({
    List<String>? board,
    List<int>? winnerIndexes,
    bool? gameOver,
    String? result,
    String? currentPlayer,
    String? playerSymbol,
    String? computerSymbol,
  }) {
    return GameModel(
      board: board ?? this.board,
      winnerIndexes: winnerIndexes ?? this.winnerIndexes,
      gameOver: gameOver ?? this.gameOver,
      result: result ?? this.result,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      playerSymbol: playerSymbol ?? this.playerSymbol,
      computerSymbol: computerSymbol ?? this.computerSymbol,
    );
  }
}
