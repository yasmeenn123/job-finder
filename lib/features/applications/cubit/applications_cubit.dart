import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../jobs/models/job_model.dart';
import '../services/applications_service.dart';
import 'applications_state.dart';

class ApplicationsCubit extends Cubit<ApplicationsState> {
  ApplicationsCubit() : super(ApplicationsLoading()) {
    // لما المستخدم يدخل بنسمع لتقديماته، ولما يخرج بنفضّي القايمة
    _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      _appsSub?.cancel();

      if (user == null) {
        emit(ApplicationsSuccess(const []));
        return;
      }

      emit(ApplicationsLoading());
      _appsSub = ApplicationsService.instance.watchApplications().listen(
            (jobs) => emit(ApplicationsSuccess(jobs)),
        onError: (_) => emit(ApplicationsError()),
      );
    });
  }

  StreamSubscription<User?>? _authSub;
  StreamSubscription<List<Job>>? _appsSub;

  /// بيسجّل التقديم (لو مسجّل قبل كده ما بيعملش حاجة)
  Future<void> apply(Job job) async {
    final current = state;
    if (current is ApplicationsSuccess && current.hasApplied(job.id)) return;

    try {
      await ApplicationsService.instance.addApplication(job);
    } catch (_) {
      // لو فشل، الشاشة بتفضل زي ما هي
    }
  }

  Future<void> remove(Job job) async {
    try {
      await ApplicationsService.instance.removeApplication(job.id);
    } catch (_) {}
  }

  @override
  Future<void> close() {
    _authSub?.cancel();
    _appsSub?.cancel();
    return super.close();
  }
}