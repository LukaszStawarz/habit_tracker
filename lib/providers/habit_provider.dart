import 'package:flutter/material.dart';
import 'package:habit_tracker/models/habits.dart';

class HabitProvider with ChangeNotifier {
  List<Habit> _habits = [];
  List<Habit> get habits => _habits;

  void addHabit(Habit habit) {
    _habits.add(habit);
    notifyListeners();
  }

  void toggleHabitCompletion(int index) {
    _habits[index].isCompletedToday = !_habits[index].isCompletedToday;

    if (_habits[index].isCompletedToday) {
      _habits[index].currentStreak++;
    }
    notifyListeners();
  }
}
