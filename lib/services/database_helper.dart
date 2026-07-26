import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
import 'dart:io';
import '../models/note.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('notes.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
CREATE TABLE notes (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  displayOrder INTEGER NOT NULL
)
''');
  }

  Future<Note> addNote(Note note) async {
    final db = await instance.database;
    
    // Assign displayOrder if not explicitly set
    int order = note.displayOrder;
    if (order == -1) {
      final result = await db.rawQuery('SELECT MAX(displayOrder) as max_order FROM notes');
      int maxOrder = (result.first['max_order'] as int?) ?? -1;
      order = maxOrder + 1;
    }

    final noteWithOrder = note.copyWith(displayOrder: order);
    final id = await db.insert('notes', noteWithOrder.toMap());
    return noteWithOrder.copyWith(id: id);
  }

  Future<Note> updateNote(Note note) async {
    final db = await instance.database;
    await db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
    return note;
  }

  Future<int> deleteNote(int id) async {
    final db = await instance.database;
    return await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteAllNotes() async {
    final db = await instance.database;
    return await db.delete('notes');
  }

  Future<List<Note>> getAllNotes() async {
    final db = await instance.database;
    final maps = await db.query(
      'notes',
      orderBy: 'displayOrder ASC',
    );

    if (maps.isNotEmpty) {
      return maps.map((map) => Note.fromMap(map)).toList();
    } else {
      return [];
    }
  }

  Future<void> updateNoteOrder(List<Note> notes) async {
    final db = await instance.database;
    
    Batch batch = db.batch();
    for (int i = 0; i < notes.length; i++) {
      batch.update(
        'notes',
        {'displayOrder': i},
        where: 'id = ?',
        whereArgs: [notes[i].id],
      );
    }
    await batch.commit(noResult: true);
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
