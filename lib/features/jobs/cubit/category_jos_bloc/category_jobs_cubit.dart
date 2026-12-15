import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/jobs_service.dart';
import 'category_jobs_state.dart';

class CategoryJobsCubit extends Cubit<CategoryJobsState> {
  CategoryJobsCubit(this.slug, this.name) : super(CategoryJobsLoading()) {
    load();
  }

  final String slug;
  final String name;
  Future<void> load({bool forceRefresh = false}) async {
    emit(CategoryJobsLoading());
    try {
      final jobs = await JobsService.instance
          .getJobsByCategory(slug, name, forceRefresh: forceRefresh);
      emit(CategoryJobsSuccess(jobs));
    } catch (_) {
      emit(CategoryJobsError());
    }
  }
}

