import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../auth/services/auth_service.dart';
import '../../jobs/models/job_model.dart';

/// بيكلّم Firestore ويحفظ الوظايف للمستخدم الحالي.
/// المسار: users / {uid} / saved_jobs / {jobId}
class SavedJobsService {
  SavedJobsService._();
  static final SavedJobsService instance = SavedJobsService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // مجموعة المحفوظات الخاصة بالمستخدم الحالي
  CollectionReference<Map<String, dynamic>> _savedCollection() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception('User not logged in');
    return _db.collection('users').doc(user.uid).collection('saved_jobs');
  }  /// بيسمع لأي تغيير في المحفوظات ويرجّع القايمة الجديدة لوحده (الأحدث أولاً)
  Stream<List<Job>> watchSavedJobs() {
    return _savedCollection()
        .orderBy('saved_at', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => Job.fromJson(d.data())).toList());
  }  /// بيحفظ نسخة كاملة من الوظيفة (اسم المستند = رقم الوظيفة، فمفيش تكرار)
  Future<void> saveJob(Job job) {
    return _savedCollection().doc(job.id.toString()).set({
      ...job.toJson(),
      'saved_at': FieldValue.serverTimestamp(),
    });
  }

  /// بيمسح الوظيفة من المحفوظات
  Future<void> removeJob(int jobId) {
    return _savedCollection().doc(jobId.toString()).delete();
  }
}