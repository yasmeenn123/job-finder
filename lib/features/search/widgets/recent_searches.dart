import 'package:flutter/material.dart';

import '../../home/widgets/section_header.dart';

class RecentSearches extends StatelessWidget {
  const RecentSearches({
    super.key,
    required this.items,
    required this.onSelect,
  });

  final List<String> items;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 32),
        child: Center(child: Text('Search by role, skill, or company')),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Recent searches', ),
        for (final item in items)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.history),
            title: Text(item),
            onTap: () => onSelect(item),
          ),
      ],
    );
  }
}