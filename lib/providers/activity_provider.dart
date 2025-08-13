import 'package:appfitness/models/activity.dart';
import 'package:appfitness/services/db_service.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_fitness_tracker/models/activity.dart';
// import 'package:flutter_fitness_tracker/services/db_service.dart';

class ActivityProvider extends ChangeNotifier {
  final DBService _db = DBService();
  List<Activity> _activities = [];

  List<Activity> get activities => _activities;

  Future<void> loadActivities() async {
    _activities = await _db.getActivities();
    notifyListeners();
  }

  Future<void> addActivity(Activity a) async {
    await _db.insertActivity(a);
    await loadActivities();
  }

  Future<void> deleteActivity(int id) async {
    await _db.deleteActivity(id);
    await loadActivities();
  }

  Future<void> updateActivity(Activity a) async {
    await _db.updateActivity(a);
    await loadActivities();
  }

  // Utilities
  Map<String, int> summaryForWeek() {
    final now = DateTime.now();
    final start = now.subtract(Duration(days: now.weekday - 1)); // monday
    final Map<String, int> map = {};
    for (int i = 0; i < 7; i++) {
      final d = DateTime(start.year, start.month, start.day + i);
      map[d.toIso8601String().substring(0, 10)] = 0;
    }

    for (final a in _activities) {
      final key = a.date.toIso8601String().substring(0, 10);
      if (map.containsKey(key)) map[key] = map[key]! + a.value;
    }
    return map;
  }

  int totalToday() {
    final todayKey = DateTime.now().toIso8601String().substring(0, 10);
    return _activities
        .where((a) => a.date.toIso8601String().substring(0, 10) == todayKey)
        .fold(0, (p, a) => p + a.value);
  }
}
