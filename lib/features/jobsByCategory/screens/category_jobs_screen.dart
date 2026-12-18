import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/models/category_model.dart';
import '../../../core/widgets/job_card.dart';
import '../../saved/cubit/saved_jobs_cubit.dart';
import '../../saved/cubit/saved_jobs_state.dart';
import '../cubit/category_jobs_cubit.dart';
import '../cubit/category_jobs_state.dart';
import '../../job_details/screens/job_details_screen.dart';
class CategoryJobsScreen extends StatelessWidget {
  const CategoryJobsScreen({super.key, required this.category});

  final JobCategory category;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CategoryJobsCubit(category.slug, category.name),
      child: Scaffold(
        appBar: AppBar(title: Text(category.name)),
        body: BlocBuilder<CategoryJobsCubit, CategoryJobsState>(
          builder: (context, state) {
            if (state is CategoryJobsLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is CategoryJobsError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Could not load jobsByCategory'),
                    TextButton(
                      onPressed: () => context
                          .read<CategoryJobsCubit>()
                          .load(forceRefresh: true),
                      child: const Text('Try again'),
                    ),
                  ],
                ),
              );
            }

            if (state is CategoryJobsSuccess) {
              if (state.jobs.isEmpty) {
                return const Center(child: Text('No jobsByCategory in this category'));
              }

              return BlocBuilder<SavedJobsCubit, SavedJobsState>(
                builder: (context, savedState) {
                  return ListView.builder(
                    padding: const EdgeInsets.all(24),
                    itemCount: state.jobs.length,
                    itemBuilder: (context, index) {
                      final job = state.jobs[index];
                      return JobCard(
                        title: job.title,
                        company: job.companyName,
                        location: job.locationLabel,
                        salary: job.salaryLabel,
                        type: job.typeLabel,
                        isSaved: savedState is SavedJobsSuccess &&
                            savedState.isSaved(job.id),
                        onSaveTap: () =>
                            context.read<SavedJobsCubit>().toggle(job),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => JobDetailsScreen(job: job),
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}