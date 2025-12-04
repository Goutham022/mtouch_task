import 'package:flutter/material.dart';

class TitleDateWidget extends StatelessWidget {
  const TitleDateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Utsav Name',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: const [
            Icon(
              Icons.calendar_month_rounded,
              size: 16,
              color: Colors.grey,
            ),
            SizedBox(width: 6),
            Text(
              '3 December 2024 at 4 PM',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

