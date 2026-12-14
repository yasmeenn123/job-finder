import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class TypeBadge extends StatelessWidget {
  const TypeBadge({super.key, required this.type});

  final String type;

  @override
  Widget build(BuildContext context) {
    final isContract = type == 'Contract';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isContract ? Colors.orange.shade100 : AppColors.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        type,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: isContract ? Colors.orange.shade900 : AppColors.primary,
        ),
      ),
    );
  }
}