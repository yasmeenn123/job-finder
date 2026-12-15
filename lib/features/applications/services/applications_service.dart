import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../jobs/models/job_model.dart';

/// بيكلّم Firestore ويسجّل الوظايف اللي قدّمتي عليها.
/// المسار: users / {uid} / applications / {jobId}
class ApplicationsService {
  ApplicationsService._();
  static final ApplicationsService instance = ApplicationsService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _collection() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception('User not logged in');
    return _db.collection('users').doc(user.uid).collection('applications');
  }

  /// بيسمع لأي تغيير في التقديمات (الأحدث أولاً)
  Stream<List<Job>> watchApplications() {
    return _collection()
        .orderBy('applied_at', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => Job.fromJson(d.data())).toList());
  }

  /// بيسجّل إنك قدّمتي على الوظيفة (نسخة كاملة منها + وقت التقديم)
  Future<void> addApplication(Job job) {
    return _collection().doc(job.id.toString()).set({
      ...job.toJson(),
      'applied_at': FieldValue.serverTimestamp(),
    });
  }

  /// بيشيل الوظيفة من التقديمات
  Future<void> removeApplication(int jobId) {
    return _collection().doc(jobId.toString()).delete();
  }
}