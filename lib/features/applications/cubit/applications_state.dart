import '../../jobs/models/job_model.dart';

abstract class ApplicationsState {}

class ApplicationsLoading extends ApplicationsState {}

class ApplicationsSuccess extends ApplicationsState {
  ApplicationsSuccess(this.jobs);

  final List<Job> jobs;

  /// هل قدّمتي على الوظيفة دي؟
  bool hasApplied(int jobId) => jobs.any((job) => job.id == jobId);
}

class ApplicationsError extends ApplicationsState {}