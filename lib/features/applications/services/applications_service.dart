import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/models/job_model.dart';


class ApplicationsService {
  ApplicationsService._();
  static final ApplicationsService instance = ApplicationsService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _collection() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception('User not logged in');
    return _db.collection('users').doc(user.uid).collection('applications');
  }

  Stream<List<Job>> watchApplications() {
    return _collection()
        .orderBy('applied_at', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => Job.fromJson(d.data())).toList());
  }

  Future<void> addApplication(Job job) {
    return _collection().doc(job.id.toString()).set({
      ...job.toJson(),
      'applied_at': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeApplication(int jobId) {
    return _collection().doc(jobId.toString()).delete();
  }
}