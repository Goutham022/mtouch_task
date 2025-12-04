import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class PrivacyTagWidget extends StatelessWidget {
  const PrivacyTagWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 132, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(899),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.lock_rounded,
            size: 16,
            color: AppColors.green,
          ),
          const SizedBox(width: 6),
          Text(
            'Private',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.green,
            ),
          ),
        ],
      ),
    );
  }
}

