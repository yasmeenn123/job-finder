
import '../../../core/models/job_model.dart';

class SearchState {
  const SearchState(this.recent);

  final List<String> recent;
}

class SearchInitial extends SearchState {
  const SearchInitial(super.recent);
}

class SearchLoading extends SearchState {
  const SearchLoading(super.recent);
}

class SearchSuccess extends SearchState {
  const SearchSuccess(super.recent, this.jobs);

  final List<Job> jobs;
}

class SearchError extends SearchState {
  const SearchError(super.recent);
}