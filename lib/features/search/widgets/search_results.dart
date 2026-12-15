import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/job_card.dart';
import '../../jobs/models/job_model.dart';
import '../../jobs/screens/job_details_screen.dart';
import '../../saved/cubit/saved_jobs_cubit.dart';
import '../../saved/cubit/saved_jobs_state.dart';

class SearchResults extends StatelessWidget {
  const SearchResults({super.key, required this.jobs});

  final List<Job> jobs;

  @override
  Widget build(BuildContext context) {
    if (jobs.isEmpty) {
      return const Center(child: Text('No results found'));
    }

    return BlocBuilder<SavedJobsCubit, SavedJobsState>(
      builder: (context, savedState) {
        return Column(
          children: [
            for (final job in jobs)
              JobCard(
                title: job.title,
                company: job.companyName,
                location: job.locationLabel,
                salary: job.salaryLabel,
                type: job.typeLabel,
                isSaved: savedState is SavedJobsSuccess &&
                    savedState.isSaved(job.id),
                onSaveTap: () => context.read<SavedJobsCubit>().toggle(job),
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
}