// import 'package:flutter/foundation.dart';

class Activity {
  int? id;
  DateTime date;
  String type; // e.g., Steps, Workout, Calories
  int value; // for steps or calories or minutes
  String notes;

  Activity({
    this.id,
    required this.date,
    required this.type,
    required this.value,
    this.notes = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'type': type,
      'value': value,
      'notes': notes,
    };
  }

  factory Activity.fromMap(Map<String, dynamic> map) {
    return Activity(
      id: map['id'] as int?,
      date: DateTime.parse(map['date'] as String),
      type: map['type'] as String,
      value: map['value'] as int,
      notes: map['notes'] as String? ?? '',
    );
  }
}