// models/score_model.dart
class ScoreModel {
  final String displayName;
  final int wins;
  final int losses;
  final int draws;
  final int totalGames;
  final double winRate;

  ScoreModel({
    required this.displayName,
    required this.wins,
    required this.losses,
    required this.draws,
    required this.totalGames,
    required this.winRate,
  });
}



final List<ScoreModel> sampleLeaderboard = [
  ScoreModel(
    displayName: "Alice",
    wins: 30,
    losses: 5,
    draws: 2,
    totalGames: 37,
    winRate: 0.81,
  ),
  ScoreModel(
    displayName: "Bob",
    wins: 25,
    losses: 10,
    draws: 5,
    totalGames: 40,
    winRate: 0.625,
  ),
  ScoreModel(
    displayName: "Charlie",
    wins: 20,
    losses: 12,
    draws: 8,
    totalGames: 40,
    winRate: 0.5,
  ),
  ScoreModel(
    displayName: "David",
    wins: 15,
    losses: 10,
    draws: 5,
    totalGames: 30,
    winRate: 0.5,
  ),
  ScoreModel(
    displayName: "Eva",
    wins: 12,
    losses: 8,
    draws: 4,
    totalGames: 24,
    winRate: 0.5,
  ),
];
