class UserModel {
  final String id;
  final String email;
  final String displayName;
  final String? photoUrl;
  final int wins;
  final int losses;
  final int draws;
  final DateTime createdAt;
  final DateTime lastSeen;

  UserModel({
    required this.id,
    required this.email,
    required this.displayName,
    this.photoUrl,
    required this.wins,
    required this.losses,
    required this.draws,
    required this.createdAt,
    required this.lastSeen,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'wins': wins,
      'losses': losses,
      'draws': draws,
      'createdAt': createdAt.toIso8601String(),
      'lastSeen': lastSeen.toIso8601String(),
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'],
      displayName: json['displayName'],
      photoUrl: json['photoUrl'],
      wins: json['wins'],
      losses: json['losses'],
      draws: json['draws'],
      createdAt: DateTime.parse(json['createdAt']),
      lastSeen: DateTime.parse(json['lastSeen']),
    );
  }
}
