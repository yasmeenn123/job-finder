import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileService {
  ProfileService._();
  static final ProfileService instance = ProfileService._();

  final _db = FirebaseFirestore.instance;

  DocumentReference<Map<String, dynamic>> _doc() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception('User not logged in');
    return _db.collection('users').doc(user.uid);
  }

  /// بيسمع لتغيّر المجال المفضل (name فقط، لأن الفلترة بالاسم)
  Stream<String?> watchPreferredField() {
    return _doc().snapshots().map((s) => s.data()?['preferredField'] as String?);
  }

  Future<void> setPreferredField(String? name) {
    return _doc().set({'preferredField': name}, SetOptions(merge: true));
  }
}