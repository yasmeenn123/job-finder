import 'package:final_project/features/home/widgets/categories_list.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../widgets/latest_jobs_list.dart';
import '../widgets/section_header.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              'Good morning,',
              style: TextStyle(color: AppColors.onSurfaceVariant),
            ),
            const Text(
              'Alex Rivera',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            const SectionHeader(title: 'Categories'),
            const SizedBox(height: 10),
            const CategoriesList(),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Latest Jobs'),
            const SizedBox(height: 6),
            const LatestJobsList(count: 5),
          ],
        ),
      ),
    );
  }
}