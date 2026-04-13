import 'package:flutter/material.dart';

class FeatureItem {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> tags;

  const FeatureItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    this.tags = const [],
  });
}
