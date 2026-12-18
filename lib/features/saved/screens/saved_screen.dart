import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/widgets/job_card.dart';
import '../../job_details/screens/job_details_screen.dart';
import '../cubit/saved_jobs_cubit.dart';
import '../cubit/saved_jobs_state.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<SavedJobsCubit, SavedJobsState>(
        builder: (context, state) {
          if (state is SavedJobsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is SavedJobsError) {
            return const Center(child: Text('Could not load saved jobsByCategory'));
          }

          if (state is SavedJobsSuccess) {
            return ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const Text(
                  'Saved jobsByCategory',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                if (state.jobs.isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 48),
                    child: Center(child: Text('No saved jobsByCategory yet')),
                  ),
                for (final job in state.jobs)
                  JobCard(
                    title: job.title,
                    company: job.companyName,
                    location: job.locationLabel,
                    salary: job.salaryLabel,
                    type: job.typeLabel,
                    isSaved: true,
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
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}