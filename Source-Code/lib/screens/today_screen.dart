import 'package:flutter/material.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.today, size: 48),
          SizedBox(height: 12),
          Text('Today\'s Care Routine'),
        ],
      ),
    );
  }
}
