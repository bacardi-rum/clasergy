import 'package:clasergy/models/coach_model.dart';
import 'package:clasergy/models/course_model.dart';
import 'package:clasergy/models/gym_model.dart';
import 'package:clasergy/models/record_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DataBase {
  static Database? _database;
  static bool _isInitialized = false;

  static Future<void> initialize() async {
    if (_isInitialized) return;
    final databasePath = await getDatabasesPath();
    final dbPath = join(databasePath, 'clasergy.db');
    print(dbPath);
    _database = await openDatabase(dbPath, version: 1);
    await CoachModel().create();
    await CourseModel().create();
    await GymModel().create();
    await RecordModel().create();
    _isInitialized = true;
  }

  static Future<Database> getInstance() async {
    return _database!;
  }
}
