import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../jobs/models/job_model.dart';
import '../cubit/applications_cubit.dart';

/// خطوات التقديم: بنفتح لينك الوظيفة، وبنسأل "قدّمتي فعلاً؟"،
/// ولو آه بنسجّل الوظيفة في Applications.
Future<void> applyToJob(BuildContext context, Job job) async {
  // بنجهّز اللي محتاجينه قبل الـ await
  final cubit = context.read<ApplicationsCubit>();
  final messenger = ScaffoldMessenger.of(context);

  // 1) افتحي لينك الوظيفة على Remotive
  final uri = Uri.tryParse(job.url);
  final opened = uri != null &&
      await launchUrl(uri, mode: LaunchMode.externalApplication);

  if (!opened) {
    messenger.showSnackBar(
      const SnackBar(content: Text('Could not open the job link')),
    );
    return;
  }
  if (!context.mounted) return;

  // 2) اسألي المستخدمة: قدّمتي فعلاً؟
  final applied = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Did you apply?'),
      content: const Text('We will add this job to your Applications.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Not yet'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text('Yes, I applied'),
        ),
      ],
    ),
  );

  // 3) لو آه، سجّلي التقديم
  if (applied == true) {
    await cubit.apply(job);
    messenger.showSnackBar(
      const SnackBar(content: Text('Added to Applications')),
    );
  }
}