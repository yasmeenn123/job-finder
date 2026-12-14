import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../widgets/application_card.dart';

class ApplicationsScreen extends StatelessWidget {
  const ApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Applications',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(child: _StatBox(value: '12', label: 'Total Sent')),
              SizedBox(width: 12),
              Expanded(child: _StatBox(value: '3', label: 'Interviews')),
              SizedBox(width: 12),
              Expanded(child: _StatBox(value: '1', label: 'Offers')),
            ],
          ),
          const SizedBox(height: 16),
          const SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _FilterChip(label: 'Applied'),
                _FilterChip(label: 'Interview'),
                _FilterChip(label: 'Offer'),
                _FilterChip(label: 'Rejected'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const ApplicationCard(
            title: 'Senior Product Designer',
            company: 'Linear',
            status: 'Applied',
            note: 'Submitted Dec 4, 2026',
            actionLabel: 'View',
          ),
          const ApplicationCard(
            title: 'Staff Frontend Engineer',
            company: 'Vercel',
            status: 'Applied',
            note: 'Submitted Dec 2, 2026',
            actionLabel: 'View',
          ),
          const ApplicationCard(
            title: 'Design Systems Engineer',
            company: 'Raycast',
            status: 'Interview',
            note: 'Portfolio review · Dec 9',
            actionLabel: 'Details',
          ),
          const ApplicationCard(
            title: 'Product Designer, Mobile',
            company: 'Notion',
            status: 'Offer',
            note: 'Received Dec 5, 2026',
            actionLabel: 'Review Offer',
          ),
          const ApplicationCard(
            title: 'Frontend Architect',
            company: 'Stripe',
            status: 'Rejected',
            note: 'Closed Nov 28, 2026',
            actionLabel: 'View',
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.black12),
      ),
      child: Text(label, style: const TextStyle(fontSize: 13)),
    );
  }
}