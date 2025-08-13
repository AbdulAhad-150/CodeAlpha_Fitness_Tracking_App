import 'dart:async';
import 'package:appfitness/models/activity.dart';
// import 'package:flutter_fitness_tracker/models/activity.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
// import 'dart:io';

class DBService {
  static final DBService _instance = DBService._internal();
  factory DBService() => _instance;
  DBService._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, 'fitness.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE activities(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT,
            type TEXT,
            value INTEGER,
            notes TEXT
          )
        ''');
      },
    );
  }

  Future<int> insertActivity(Activity a) async {
    final db = await database;
    return await db.insert('activities', a.toMap());
  }

  Future<List<Activity>> getActivities() async {
    final db = await database;
    final maps = await db.query('activities', orderBy: 'date DESC');
    return maps.map((m) => Activity.fromMap(m)).toList();
  }

  Future<int> deleteActivity(int id) async {
    final db = await database;
    return await db.delete('activities', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> updateActivity(Activity a) async {
    final db = await database;
    return await db.update(
      'activities',
      a.toMap(),
      where: 'id = ?',
      whereArgs: [a.id],
    );
  }
}
