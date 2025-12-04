import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class SectionHeaderWidget extends StatelessWidget {
  final String title;
  final IconData? trailingIcon;
  final String? trailingText;

  const SectionHeaderWidget({
    super.key,
    required this.title,
    this.trailingIcon,
    this.trailingText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
        ),
        if (trailingText != null)
          Text(
            trailingText!,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.orange,
              fontWeight: FontWeight.w600,
            ),
          ),
        if (trailingIcon != null)
          Icon(
            trailingIcon!,
            size: 20,
            color: Colors.grey.shade600,
          ),
      ],
    );
  }
}

