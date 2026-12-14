import 'package:flutter/material.dart';

import '../../../core/widgets/job_card.dart';
import '../../home/widgets/section_header.dart';
import '../../jobs/models/job_model.dart';

class SearchResults extends StatelessWidget {
  const SearchResults({
    super.key,
    required this.future,
    required this.onRetry,
  });

  final Future<List<Job>>? future;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Job>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          debugPrint('Search error: ${snapshot.error}');
          return Center(
            child: TextButton(
              onPressed: onRetry,
              child: const Text('Something went wrong. Try again'),
            ),
          );
        }

        final jobs = snapshot.data ?? [];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: 'Results',
              actionLabel: '${jobs.length} matches',
            ),
            const SizedBox(height: 10),
            if (jobs.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(child: Text('No jobs found')),
              )
            else
              for (final job in jobs)
                JobCard(
                  title: job.title,
                  company: job.companyName,
                  location: job.locationLabel,
                  salary: job.salaryLabel,
                  type: job.typeLabel,
                ),
          ],
        );
      },
    );
  }
}