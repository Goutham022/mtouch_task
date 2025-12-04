import 'package:flutter/material.dart';

class FacilitiesRowWidget extends StatelessWidget {
  const FacilitiesRowWidget({super.key});

  Widget _facility(String label, IconData icon) {
    return Expanded(
      child: Container(
        height: 120,
        padding: const EdgeInsets.all(12),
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: Colors.grey.shade200,
              child: Icon(
                icon,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _facility('Drinking\nWater', Icons.local_drink_outlined),
        const SizedBox(width: 8),
        _facility(
          'Wheelchair\nAccessible Car Park',
          Icons.accessible_forward_rounded,
        ),
        const SizedBox(width: 8),
        _facility(
          'Wheelchair\nAccessible Car Park',
          Icons.accessible_forward_rounded,
        ),
        const SizedBox(width: 8),
        _facility(
          'Wheelchair\nAccessible Car Park',
          Icons.accessible_forward_rounded,
        ),
      ],
    );
  }
}

