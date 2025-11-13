import 'package:flutter/material.dart';

class AchievementWidget extends StatelessWidget {
  final String title;
  final String description;
  const AchievementWidget({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.emoji_events_outlined),
      title: Text(title),
      subtitle: Text(description),
    );
  }
}
