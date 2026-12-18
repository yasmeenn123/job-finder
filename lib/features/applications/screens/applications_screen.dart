import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/job_card.dart';
import '../../job_details/screens/job_details_screen.dart';
import '../../saved/cubit/saved_jobs_cubit.dart';
import '../../saved/cubit/saved_jobs_state.dart';
import '../cubit/applications_cubit.dart';
import '../cubit/applications_state.dart';

class ApplicationsScreen extends StatelessWidget {
  const ApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<SavedJobsCubit, SavedJobsState>(
        builder: (context, savedState) {
          return BlocBuilder<ApplicationsCubit, ApplicationsState>(
            builder: (context, state) {
              return ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  const Text(
                    'Applications',
                    style:
                    TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),
                  if (state is ApplicationsLoading)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 32),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  if (state is ApplicationsError)
                    const Center(child: Text('Could not load applications')),
                  if (state is ApplicationsSuccess && state.jobs.isEmpty)
                    const Padding(
                      padding: EdgeInsets.only(top: 48),
                      child: Center(child: Text('No applications yet')),
                    ),
                  if (state is ApplicationsSuccess)
                    for (final job in state.jobs)
                      JobCard(
                        title: job.title,
                        company: job.companyName,
                        location: job.locationLabel,
                        salary: job.salaryLabel,
                        type: job.typeLabel,
                        isApplied: true,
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
        },
      ),
    );
  }
}