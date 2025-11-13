import 'package:flutter/material.dart';

class StreakCounter extends StatelessWidget {
  final int current;
  final int longest;
  const StreakCounter({super.key, required this.current, required this.longest});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('🔥 $current'),
        const SizedBox(width: 12),
        Text('🏆 $longest'),
      ],
    );
  }
}
