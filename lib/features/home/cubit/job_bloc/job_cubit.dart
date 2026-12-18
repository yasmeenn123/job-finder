import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/jobs_service.dart';
import 'job_state.dart';


class JobsCubit extends Cubit<JobsState> {
  JobsCubit() : super(JobsLoading()) {
    load();
  }

  Future<void> load({bool forceRefresh = false}) async {
    emit(JobsLoading());
    try {
      final jobs = await JobsService.instance.getJobs(forceRefresh: forceRefresh);
      emit(JobsSuccess(jobs));
    } catch (_) {
      emit(JobsError());
    }
  }
}