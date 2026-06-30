import 'package:flutter/material.dart';
import 'package:clareza_financeira/core/theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(
          Icons.insights, // A simple icon representing clarity/insights
          size: 60,
          color: AppColors.primary,
        ),
        const SizedBox(height: 16),
        Text(
          'Clareza Financeira',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
