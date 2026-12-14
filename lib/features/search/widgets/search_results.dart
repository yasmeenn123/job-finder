import 'package:flutter/material.dart';

import '../../../core/widgets/job_card.dart';
import '../../home/widgets/section_header.dart';
import '../../jobs/models/job_model.dart';
import '../../jobs/screens/job_details_screen.dart';

class SearchResults extends StatelessWidget {
  const SearchResults({super.key, required this.jobs});

  final List<Job> jobs;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: 'Results', actionLabel: '${jobs.length} matches'),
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
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => JobDetailsScreen(job: job)),
              ),
            ),
      ],
    );
  }
}