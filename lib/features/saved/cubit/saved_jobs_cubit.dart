import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../jobs/models/job_model.dart';
import '../services/saved_jobs_service.dart';
import 'saved_jobs_state.dart';

class SavedJobsCubit extends Cubit<SavedJobsState> {
  SavedJobsCubit() : super(SavedJobsLoading()) {
    debugPrint('CUBIT created: $hashCode');
    _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      debugPrint('AUTH user: ${user?.uid}');
      _savedSub?.cancel();
      if (user == null) {
        emit(SavedJobsSuccess(const []));
        return;
      }
      emit(SavedJobsLoading());
      _savedSub = SavedJobsService.instance.watchSavedJobs().listen(
            (jobs) {
          debugPrint('STREAM got ${jobs.length} jobs');
          emit(SavedJobsSuccess(jobs));
        },
        onError: (e) {
          debugPrint('Stream error: $e');
          emit(SavedJobsError());
        },
      );
    });
  }

  StreamSubscription<User?>? _authSub;
  StreamSubscription<List<Job>>? _savedSub;

  Future<void> toggle(Job job) async {
    debugPrint('TOGGLE cubit: $hashCode, state: $state');
    final current = state;
    final alreadySaved = current is SavedJobsSuccess && current.isSaved(job.id);

    try {
      if (alreadySaved) {
        await SavedJobsService.instance.removeJob(job.id);
      } else {
        await SavedJobsService.instance.saveJob(job);
      }
      debugPrint('Save/remove DONE');
    } catch (e) {
      debugPrint('Save error: $e');
    }
  }

  @override
  Future<void> close() {
    _authSub?.cancel();
    _savedSub?.cancel();
    return super.close();
  }
}