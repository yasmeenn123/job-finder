import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../applications/cubit/applications_cubit.dart';
import '../../applications/cubit/applications_state.dart';
import '../../applications/widgets/apply_flow.dart';
import '../../saved/cubit/saved_jobs_cubit.dart';
import '../../saved/cubit/saved_jobs_state.dart';
import '../models/job_model.dart';
import 'package:flutter_html/flutter_html.dart';
class JobDetailsScreen extends StatelessWidget {
  const JobDetailsScreen({super.key, required this.job});

  final Job job;
  // HTML PROBLEM
  String _cleanHtml(String html) {
    return html
        .replaceAll(RegExp(r'\sstyle="[^"]*"', caseSensitive: false), '')
        .replaceAll(RegExp(r"\sstyle='[^']*'", caseSensitive: false), '');
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Details'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 30,
                    child: Text(
                      job.companyName.isNotEmpty
                          ? job.companyName[0].toUpperCase()
                          : '?',
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    job.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(job.companyName),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      Chip(label: Text(job.typeLabel)),
                      Chip(label: Text(job.locationLabel)),
                      Chip(label: Text(job.salaryLabel)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'About the role',
                    style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  // Text(job.description),
                  Html(data: _cleanHtml(job.description)),// عشان النث بيظخر كانه html
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: BlocBuilder<SavedJobsCubit, SavedJobsState>(
                  builder: (context, savedState) {
                    final isSaved =
                        savedState is SavedJobsSuccess && savedState.isSaved(job.id);
                    return OutlinedButton.icon(
                      onPressed: () => context.read<SavedJobsCubit>().toggle(job),
                      icon: Icon(
                        isSaved ? Icons.bookmark : Icons.bookmark_border,
                      ),
                      label: Text(isSaved ? 'Saved' : 'Save'),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: BlocBuilder<ApplicationsCubit, ApplicationsState>(
                  builder: (context, appState) {
                    final applied =
                        appState is ApplicationsSuccess && appState.hasApplied(job.id);
                    return FilledButton(
                      onPressed: applied ? null : () => applyToJob(context, job),
                      child: Text(applied ? 'Applied' : 'Apply Now'),
                    );
                  },
                ),
              ),            ],
          ),
        ),
      ),    );
  }
}