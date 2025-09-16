class MultiplayerGameModel {
  List<String> board;
  String player1Symbol;
  String player2Symbol;
  String currentPlayer;
  bool gameOver;
  String result; // "X", "O" ya "Draw"
  List<int> winnerIndexes;
  int player1Score;
  int player2Score;

  MultiplayerGameModel({
    required this.board,
    this.player1Symbol = 'X',
    this.player2Symbol = 'O',
    this.currentPlayer = 'X',
    this.gameOver = false,
    this.result = '',
    this.winnerIndexes = const [],
    this.player1Score = 0,
    this.player2Score = 0,
  });

  MultiplayerGameModel copyWith({
    List<String>? board,
    String? player1Symbol,
    String? player2Symbol,
    String? currentPlayer,
    bool? gameOver,
    String? result,
    List<int>? winnerIndexes,
    int? player1Score,
    int? player2Score,
  }) {
    return MultiplayerGameModel(
      board: board ?? this.board,
      player1Symbol: player1Symbol ?? this.player1Symbol,
      player2Symbol: player2Symbol ?? this.player2Symbol,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      gameOver: gameOver ?? this.gameOver,
      result: result ?? this.result,
      winnerIndexes: winnerIndexes ?? this.winnerIndexes,
      player1Score: player1Score ?? this.player1Score,
      player2Score: player2Score ?? this.player2Score,
    );
  }
}
