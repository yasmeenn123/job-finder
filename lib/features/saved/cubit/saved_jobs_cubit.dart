import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/models/job_model.dart';
import '../services/saved_jobs_service.dart';
import 'saved_jobs_state.dart';
class SavedJobsCubit extends Cubit<SavedJobsState> {
  SavedJobsCubit() : super(SavedJobsLoading()) {
    _authSub =
        FirebaseAuth.instance.authStateChanges().listen(_onUserChanged);
  }

  final _service = SavedJobsService.instance;
  StreamSubscription<User?>? _authSub;
  StreamSubscription<List<Job>>? _savedSub;

  void _onUserChanged(User? user) {
    _savedSub?.cancel();

    if (user == null) {
      emit(SavedJobsSuccess(const []));
      return;
    }

    emit(SavedJobsLoading());
    _savedSub = _service.watchSavedJobs().listen(
          (jobs) => emit(SavedJobsSuccess(jobs)),
      onError: (e) {
        debugPrint('Stream error: $e');
        emit(SavedJobsError());
      },
    );
  }
  Future<void> toggle(Job job) async {
    final current = state;
    final isSaved = current is SavedJobsSuccess && current.isSaved(job.id);
    try {
      await (isSaved ? _service.removeJob(job.id) : _service.saveJob(job));
    } catch (e) {
      debugPrint('Save error: $e');
    }
  }
  //
  @override
  Future<void> close() {
    _authSub?.cancel();
    _savedSub?.cancel();
    return super.close();
  }
}