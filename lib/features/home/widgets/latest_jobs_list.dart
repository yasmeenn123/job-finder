import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/job_card.dart';
import '../../job_details/screens/job_details_screen.dart';
import '../../saved/cubit/saved_jobs_cubit.dart';
import '../../saved/cubit/saved_jobs_state.dart';
import '../cubit/job_bloc/job_cubit.dart';
import '../cubit/job_bloc/job_state.dart';

class LatestJobsList extends StatelessWidget {
  const LatestJobsList({super.key, this.count = 5});

  final int count;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<JobsCubit, JobsState>(
      builder: (context, state) {
        if (state is JobsLoading) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is JobsError) {
          return Center(
            child: Column(
              children: [
                const Text('Could not load jobsByCategory'),
                TextButton(
                  onPressed: () =>
                      context.read<JobsCubit>().load(forceRefresh: true),
                  child: const Text('Try again'),
                ),
              ],
            ),
          );
        }

        if (state is JobsSuccess) {
          if (state.jobs.isEmpty) {
            return const Center(child: Text('No jobsByCategory found'));
          }

          return BlocBuilder<SavedJobsCubit, SavedJobsState>(
            builder: (context, savedState) {
              return Column(
                children: [
                  for (final job in state.jobs.take(count))
                    JobCard(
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
                    ),
                ],
              );
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}