import 'dart:io';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
import 'note_model.dart';

class Database {
  sqflite.Database? _db;

  Future<void> create() async {
    if (_db != null) return;

    Directory path = await getApplicationDocumentsDirectory();
    String dbPath = join(path.path, "database.db");

    _db = await sqflite.openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE Note (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            body TEXT NOT NULL,
            date TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<sqflite.Database> get database async {
    if (_db == null) {
      await create();
    }
    return _db!;
  }

  Future<List<Note>> getAllNotes() async {
    final db = await database;
    final maps = await db.query('Note');
    if (maps.isNotEmpty) {
      return maps.map((map) => Note.fromMap(map)).toList();
    }
    return [];
  }

  Future<void> addNote(Note note) async {
    final db = await database;
    note.id = await db.insert('Note', note.toMap());
  }

  Future<void> updateNote(Note oldNote, Note newNote) async {
    final db = await database;
    await db.update(
      'Note',
      newNote.toMap(),
      where: 'id = ?',
      whereArgs: [oldNote.id],
    );
  }

  Future<void> deleteNote(Note note) async {
    final db = await database;
    await db.delete(
      'Note',
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<void> deleteAllNotes() async {
    final db = await database;
    await db.delete('Note');
  }
}
