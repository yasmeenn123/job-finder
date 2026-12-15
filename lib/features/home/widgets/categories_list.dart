import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../jobs/cubit/categories_bloc/categories_cubit.dart';
import '../../jobs/cubit/categories_bloc/categories_state.dart';
import '../../jobs/screens/category_jobs_screen.dart';
import 'category_item.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CategoriesCubit(),
      child: BlocBuilder<CategoriesCubit, CategoriesState>(
        builder: (context, state) {
          if (state is CategoriesLoading) {
            return const SizedBox(
              height: 44,
              child: Center(child: CircularProgressIndicator()),
            );
          }

          if (state is CategoriesError) {
            return TextButton(
              onPressed: () => context.read<CategoriesCubit>().load(),
              child: const Text('Could not load categories. Try again'),
            );
          }

          if (state is CategoriesSuccess) {
            return SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: state.categories.length,
                itemBuilder: (context, index) {
                  final category = state.categories[index];
                  return CategoryItem(
                    label: category.name,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CategoryJobsScreen(category: category),
                      ),
                    ),
                  );
                },
              ),
            );
          }

          return const SizedBox(width: 0, height: 0);
        },
      ),
    );
  }
}