import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );

  // READ
  Stream<QuerySnapshot> StreamUsers() {
    return users.orderBy('createdAt', descending: true).snapshots();
  }

  // CREATE
  Future<void> createUsers(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}
