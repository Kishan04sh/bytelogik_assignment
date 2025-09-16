import 'package:cloud_firestore/cloud_firestore.dart';

class GameServices{
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> updateResult(String userId, {int wins = 0, int losses = 0, int draws = 0}) async {
    final userRef = _db.collection('users').doc(userId);
    await userRef.update({
      'wins': FieldValue.increment(wins),
      'losses': FieldValue.increment(losses),
      'draws': FieldValue.increment(draws),
      'lastSeen': DateTime.now().toIso8601String(),
    });
  }
}