import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'event_card_widget.dart';

class KaryakramamCardsWidget extends StatelessWidget {
  const KaryakramamCardsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        EventCardWidget(
          tagColor: AppColors.orange,
          tagBackground: AppColors.lightOrange,
          tagIcon: Icons.wifi_tethering_rounded,
          tagText: 'Ongoing Now',
          title: 'Deep Mahotsav, 2024',
          subtitle: 'Ganga dwar ghat.',
        ),
        const SizedBox(height: 10),
        EventCardWidget(
          tagColor: Colors.black87,
          tagBackground: Colors.black12,
          tagIcon: Icons.calendar_today_outlined,
          tagText: 'Tomorrow at 4 PM',
          title: 'Deep Mahotsav, 2024',
          subtitle: 'Ganga dwar ghat.',
        ),
        const SizedBox(height: 10),
        EventCardWidget(
          tagColor: Colors.black87,
          tagBackground: Colors.black12,
          tagIcon: Icons.calendar_month_outlined,
          tagText: '2 December 2024 at 4 PM',
          title: 'Deep Mahotsav, 2024',
          subtitle: 'Ganga dwar ghat.',
        ),
        const SizedBox(height: 10),
        EventCardWidget(
          tagColor: Colors.black87,
          tagBackground: Colors.black12,
          tagIcon: Icons.calendar_month_outlined,
          tagText: '3 December 2024 at 4 PM',
          title: 'Deep Mahotsav, 2024',
          subtitle: 'Dashashwamedh ghat.',
          cancelled: true,
        ),
      ],
    );
  }
}

