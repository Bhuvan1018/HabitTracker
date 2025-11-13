import 'package:flutter/material.dart';

class HabitCard extends StatelessWidget {
  final String title;
  const HabitCard({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
      ),
    );
  }
}
