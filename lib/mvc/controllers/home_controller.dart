import 'package:flutter/material.dart';

import '../models/feature_item.dart';

class HomeController {
  static const List<FeatureItem> _features = [
    FeatureItem(
      title: 'Mood tracker',
      description: 'Capture how you feel, then translate that into a mindful routine.',
      icon: Icons.mood,
      color: Colors.deepPurple,
      tags: ['Daily', 'Journal'],
    ),
    FeatureItem(
      title: 'Smart goals',
      description: 'Break work into bite-size wins with built-in timers and reminders.',
      icon: Icons.track_changes,
      color: Colors.teal,
      tags: ['Focus', 'Productivity'],
    ),
    FeatureItem(
      title: 'Community rooms',
      description: 'Join themed discussions and challenge friends with mini quests.',
      icon: Icons.people_alt,
      color: Colors.orange,
      tags: ['Social', 'Motivation'],
    ),
  ];

  static const List<String> _highlights = [
    'Weekly insights to celebrate consistent streaks',
    'Adaptive palette that pumps the brand vibe',
    'Offline-ready resources stored on-device',
  ];

  const HomeController();

  List<FeatureItem> get features => List.unmodifiable(_features);

  List<String> get highlights => List.unmodifiable(_highlights);
}
