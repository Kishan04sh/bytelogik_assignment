import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';

final counterProvider = StateProvider<int>((ref) => 0);


/// ************************************************* login provider

final loginStateProvider = StateProvider<bool>((ref) {
  final storage = GetStorage();
  return storage.read('isLoggedIn') ?? false; // read saved login state
});

/// *****************************************************************