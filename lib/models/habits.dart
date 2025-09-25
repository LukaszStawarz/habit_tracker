import 'package:flutter/foundation.dart';

class Habit {
  final int? id;
  final String name;
  final String description;
  final List<String> category = [
    'Water',
    'Walk',
    'Food',
  ];
  final String emoji;
  final DateTime createdAt;
  final bool isActive;
  int currentStreak;
  bool isCompletedToday;

  Habit({
    this.id,
    required this.name,
    required this.description,
    required this.emoji,
    required this.createdAt,
    this.isActive = true,
    this.currentStreak = 0,
    this.isCompletedToday = false,
  });
}
