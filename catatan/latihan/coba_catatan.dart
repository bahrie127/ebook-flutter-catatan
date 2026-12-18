// ignore_for_file: avoid_print

import 'package:catatan/models/catatan.dart';

// Pura-pura menyimpan: menunggu 1 detik seperti menulis ke database
Future<void> simpan(Catatan catatan) async {
  await Future.delayed(const Duration(seconds: 1));
  print('Tersimpan: ${catatan.judul}');
}

Future<void> main() async {
  final catatan = Catatan(
    judul: 'Belanja mingguan',
    isi: 'Beras, telur, sayur',
    tanggal: DateTime(2026, 12, 16),
  );

  final map = catatan.toMap();
  print('Sebagai Map: $map');

  final dariMap = Catatan.fromMap({...map, 'id': 1});
  print('Kembali jadi Catatan: id ${dariMap.id}, ${dariMap.judul}');

  print('Menyimpan...');
  await simpan(catatan);
  print('Selesai');
}
