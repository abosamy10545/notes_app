import 'package:flutter/material.dart';
import 'package:task_sqflite_noteapp/db/db.dart';
import 'package:task_sqflite_noteapp/note_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper.instance.initDb();

  runApp(const NoteApp());
}
