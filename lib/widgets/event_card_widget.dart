import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class EventCardWidget extends StatelessWidget {
  final Color tagColor;
  final Color tagBackground;
  final IconData tagIcon;
  final String tagText;
  final String title;
  final String subtitle;
  final bool cancelled;

  const EventCardWidget({
    super.key,
    required this.tagColor,
    required this.tagBackground,
    required this.tagIcon,
    required this.tagText,
    required this.title,
    required this.subtitle,
    this.cancelled = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isCalendarIcon = tagIcon == Icons.calendar_today_outlined ||
        tagIcon == Icons.calendar_month_outlined;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isCalendarIcon)
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppColors.orange,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          tagIcon,
                          size: 12,
                          color: Colors.white,
                        ),
                      )
                    else
                      Icon(
                        tagIcon,
                        size: 14,
                        color: tagColor,
                      ),
                    const SizedBox(width: 6),
                    Text(
                      tagText,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: tagColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (cancelled)
                const Text(
                  'Cancelled',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              if (!cancelled) ...[
                const SizedBox(height: 8),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: Colors.grey,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

