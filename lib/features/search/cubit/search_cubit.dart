import 'package:flutter_bloc/flutter_bloc.dart';

import '../../jobs/services/jobs_service.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(const SearchInitial([]));

  String _lastQuery = '';

  Future<void> search(String value) async {
    final q = value.trim();
    _lastQuery = q;

    if (q.isEmpty) {
      emit(SearchInitial(state.recent));
      return;
    }

    emit(SearchLoading(state.recent));
    try {
      final jobs = await JobsService.instance.fetchJobs(search: q, limit: 100);

      if (q != _lastQuery) return;

      final words = q.toLowerCase().split(' ').where((w) => w.isNotEmpty);
      final filtered = jobs.where((job) {
        final text = '${job.title} ${job.companyName}'.toLowerCase();
        return words.every((w) => text.contains(w));
      }).toList();

      emit(SearchSuccess(state.recent, filtered));
    } catch (_) {
      if (q != _lastQuery) return;
      emit(SearchError(state.recent));
    }
  }

  void submit(String value) {
    final q = value.trim();
    if (q.isEmpty) return;

    final recent = [...state.recent]
      ..removeWhere((e) => e.toLowerCase() == q.toLowerCase())
      ..insert(0, q);
    if (recent.length > 5) recent.removeLast();

    emit(SearchLoading(recent));
    search(q);
  }

  void clearRecent() {
    emit(SearchInitial(const []));
  }

  void clearQuery() {
    _lastQuery = '';
    emit(SearchInitial(state.recent));
  }
}