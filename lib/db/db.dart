import 'package:sqflite/sqflite.dart';
// ignore: depend_on_referenced_packages
import 'package:path/path.dart';
import 'package:task_sqflite_noteapp/model/model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._instance();
  static Database? _database;

  DatabaseHelper._instance();
  Future<Database> get db async {
    _database ??= await initDb();
    return _database!;
  }

  Future<Database> initDb() async {
    String databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'geeksforgeeks.db');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE task(
        id INTEGER PRIMARY KEY,
        title TEXT,
        description TEXT
        )
        ''');
  }

  Future<int> insertTask(Model model) async {
    Database db = await instance.db;
    return await db.insert('task', model.toMap());
  }

  Future<int> updateTask(Model model) async {
    Database db = await instance.db;
    return await db.update(
      'task',
      model.toMap(),
      where: 'id = ?',
      whereArgs: [model.id],
    );
  }

  Future<int> deleteTask(int id) async {
    Database db = await instance.db;
    return await db.delete('task', where: 'id = ?', whereArgs: [id]);
  }

  Future getTask() async {
    Database db = await instance.db;
    List<Map<String, dynamic>> tasks = await db.query('task');
    List<Model> listModel = tasks.map((e) {
      return Model.fromJson(e);
    }).toList();
    return listModel;
  }
}
