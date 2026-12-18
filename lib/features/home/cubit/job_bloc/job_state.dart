import '../../../../core/models/job_model.dart';

class JobsState {}

class JobsLoading extends JobsState {}

class JobsSuccess extends JobsState {
  JobsSuccess(this.jobs);

  final List<Job> jobs;
}

class JobsError extends JobsState {}