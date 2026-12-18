
import '../../../../core/models/category_model.dart';
class CategoriesState {}

class CategoriesLoading extends CategoriesState {}

class CategoriesSuccess extends CategoriesState {
  CategoriesSuccess(this.categories);

  final List<JobCategory> categories;
}

class CategoriesError extends CategoriesState {}