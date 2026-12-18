import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/note.dart';

class DatabaseHelper {
  // Singleton agar hanya ada satu instance DatabaseHelper
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  // Mengambil database, atau membukanya jika belum tersedia
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDB('catatan.db');
    return _database!;
  }

  // Membuka atau membuat database
  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // Membuat tabel notes
  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');
  }

  // Menambahkan catatan baru
  Future<int> insertNote(Note note) async {
    final db = await instance.database;

    return await db.insert(
      'notes',
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Mengambil semua catatan atau mencari berdasarkan judul dan isi
  Future<List<Note>> getAllNotes({String query = ''}) async {
    final db = await instance.database;

    List<Map<String, dynamic>> maps;

    if (query.trim().isEmpty) {
      maps = await db.query(
        'notes',
        orderBy: 'created_at DESC',
      );
    } else {
      maps = await db.query(
        'notes',
        where: 'title LIKE ? OR content LIKE ?',
        whereArgs: [
          '%${query.trim()}%',
          '%${query.trim()}%',
        ],
        orderBy: 'created_at DESC',
      );
    }

    return maps.map((map) => Note.fromMap(map)).toList();
  }

  // Mengubah catatan berdasarkan ID
  Future<int> updateNote(Note note) async {
    final db = await instance.database;

    return await db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  // Menghapus catatan berdasarkan ID
  Future<int> deleteNote(int id) async {
    final db = await instance.database;

    return await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}