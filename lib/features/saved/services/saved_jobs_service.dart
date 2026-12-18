import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/models/job_model.dart';
class SavedJobsService {
  SavedJobsService._();
  static final SavedJobsService instance = SavedJobsService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _savedCollection() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception('User not logged in');
    return _db.collection('users').doc(user.uid).collection('saved_jobs');
  }
  Stream<List<Job>> watchSavedJobs() {
    return _savedCollection()
        .orderBy('saved_at', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => Job.fromJson(d.data())).toList());
  }
  Future<void> saveJob(Job job) {
    return _savedCollection().doc(job.id.toString()).set({
      ...job.toJson(),
      'saved_at': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeJob(int jobId) {
    return _savedCollection().doc(jobId.toString()).delete();
  }
}