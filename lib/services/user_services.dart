import 'package:cloud_firestore/cloud_firestore.dart';
import '../modal/user_modal.dart';

class UserRepository {
  final CollectionReference usersRef =
  FirebaseFirestore.instance.collection('users');

  Future<List<UserModel>> fetchAllUsers() async {
    try {
      final snapshot = await usersRef.get();
      return snapshot.docs
          .map((doc) => UserModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print("Failed to fetch users: $e");
      throw Exception('Failed to fetch users: $e');
    }
  }
}
