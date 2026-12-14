import 'package:flutter/material.dart';

import 'category_item.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CategoryItem(label: 'Software Dev'),
          CategoryItem(label: 'Design'),
          CategoryItem(label: 'Marketing'),
          CategoryItem(label: 'Data'),
          CategoryItem(label: 'Support'),
        ],
      ),
    );
  }
}

