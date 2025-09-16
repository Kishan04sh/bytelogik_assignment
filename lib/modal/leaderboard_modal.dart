import '../modal/user_modal.dart';

class LeaderboardState {
  final bool isLoading;
  final List<UserModel> users;
  final String? error;

  LeaderboardState({
    required this.isLoading,
    required this.users,
    this.error,
  });

  LeaderboardState copyWith({
    bool? isLoading,
    List<UserModel>? users,
    String? error,
  }) {
    return LeaderboardState(
      isLoading: isLoading ?? this.isLoading,
      users: users ?? this.users,
      error: error,
    );
  }
}
