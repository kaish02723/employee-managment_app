import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;

    var dbPath = await getDatabasesPath();

    _database = await openDatabase(
      join(dbPath, "employee_management.db"),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE employee(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            department TEXT,
            designation TEXT,
            phone TEXT
          )
        ''');
      },
    );

    return _database!;
  }

  static Future<int> insert(
      Map<String, dynamic> employee) async {
    final db = await database;

    return await db.insert(
      "employee",
      employee,
    );
  }

  static Future<List<Map<String, dynamic>>> getEmployees() async {
    final db = await database;

    return await db.query("employee");
  }

  static Future<void> update(
      int id,
      Map<String, dynamic> employee) async {
    final db = await database;

    await db.update(
      "employee",
      employee,
      where: "id=?",
      whereArgs: [id],
    );
  }

  static Future<void> delete(
      int id,
      ) async {
    final db = await database;

    await db.delete(
      "employee",
      where: "id=?",
      whereArgs: [id],
    );
  }
}