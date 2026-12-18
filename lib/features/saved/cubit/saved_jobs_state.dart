
import '../../../core/models/job_model.dart';

abstract class SavedJobsState {}

class SavedJobsLoading extends SavedJobsState {}

class SavedJobsSuccess extends SavedJobsState {
  SavedJobsSuccess(this.jobs);

  final List<Job> jobs;

  bool isSaved(int jobId) => jobs.any((job) => job.id == jobId);
}

class SavedJobsError extends SavedJobsState {}