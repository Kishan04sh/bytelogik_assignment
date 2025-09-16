import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modal/leaderboard_modal.dart';
import '../services/user_services.dart';


/// **************************************************  controller

class LeaderboardViewModel extends StateNotifier<LeaderboardState> {
  final UserRepository _userRepository;

  LeaderboardViewModel(this._userRepository)
      : super(LeaderboardState(isLoading: true, users: [])) {
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      final users = await _userRepository.fetchAllUsers();
      // Sort by wins descending
      users.sort((a, b) => b.wins.compareTo(a.wins));
      state = state.copyWith(isLoading: false, users: users);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}


/// ************************************ LeaderboardViewModel Provider ************************


final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository();
});

final leaderboardViewModelProvider =
StateNotifierProvider<LeaderboardViewModel, LeaderboardState>((ref) {
  final repo = ref.read(userRepositoryProvider);
  return LeaderboardViewModel(repo);
});


/// ***************************************************************************