import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/jobs_service.dart';
import 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit() : super(CategoriesLoading()){
    load();
  }

  Future<void> load() async {
    emit(CategoriesLoading());
    try {
      final data = await JobsService.instance.getCategories();
      emit(CategoriesSuccess(data));
    } catch (_) {
      emit(CategoriesError());
    }
  }
}
