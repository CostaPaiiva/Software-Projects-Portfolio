import 'package:flutter/material.dart';
import 'package:clareza_financeira/core/theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 84,
          height: 84,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.premiumGradient,
            boxShadow: const [
              BoxShadow(
                color: Color(0x331B0008),
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: const Icon(
            Icons.insights,
            size: 42,
            color: AppColors.white,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Clareza Financeira',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.6,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
