import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/catatan.dart';

class DatabaseHelper {
  DatabaseHelper._();

  // Satu pintu ke database untuk seluruh aplikasi
  static final DatabaseHelper instance = DatabaseHelper._();

  Database? _db;

  Future<Database> get database async {
    return _db ??= await _buka();
  }

  Future<Database> _buka() async {
    final folder = await getDatabasesPath();
    return openDatabase(
      join(folder, 'catatan.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE catatan (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            judul TEXT NOT NULL,
            isi TEXT NOT NULL,
            tanggal TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> tambah(Catatan catatan) async {
    final db = await database;
    final data = catatan.toMap()..remove('id');
    return db.insert('catatan', data);
  }

  Future<List<Catatan>> semua({String cari = ''}) async {
    final db = await database;
    final hasil = await db.query(
      'catatan',
      where: cari.isEmpty ? null : 'judul LIKE ? OR isi LIKE ?',
      whereArgs: cari.isEmpty ? null : ['%$cari%', '%$cari%'],
      orderBy: 'tanggal DESC',
    );
    return hasil.map(Catatan.fromMap).toList();
  }

  Future<int> ubah(Catatan catatan) async {
    final db = await database;
    return db.update(
      'catatan',
      catatan.toMap(),
      where: 'id = ?',
      whereArgs: [catatan.id],
    );
  }

  Future<int> hapus(int id) async {
    final db = await database;
    return db.delete('catatan', where: 'id = ?', whereArgs: [id]);
  }
}
