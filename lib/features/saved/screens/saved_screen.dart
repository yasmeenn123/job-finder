import 'package:flutter/material.dart';

import '../../../core/widgets/job_card.dart';


class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: const [
          Text(
            'Saved jobs',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 16),
          JobCard(
            title: 'Senior Product Designer',
            company: 'Linear',
            location: 'Remote · Worldwide',
            salary: r'$145k–$175k',
            type: 'Full-time',
            isSaved: true,
          ),
          JobCard(
            title: 'Backend Go Developer',
            company: 'Stripe',
            location: 'Remote · North America',
            salary: r'$160k–$190k',
            type: 'Full-time',
            isSaved: true,
          ),
        ],
      ),
    );
  }
}