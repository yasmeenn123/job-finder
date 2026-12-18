

import '../../../core/models/job_model.dart';

class CategoryJobsState {}

class CategoryJobsLoading extends CategoryJobsState {}

class CategoryJobsSuccess extends CategoryJobsState {
  CategoryJobsSuccess(this.jobs);

  final List<Job> jobs;
}

class CategoryJobsError extends CategoryJobsState {}