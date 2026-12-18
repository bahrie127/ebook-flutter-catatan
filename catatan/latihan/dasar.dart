// ignore_for_file: avoid_print

// Fungsi: menerima teks, mengembalikan teks yang sudah dipendekkan
String ringkas(String teks, {int maks = 20}) {
  if (teks.length <= maks) {
    return teks;
  }
  return '${teks.substring(0, maks)}...';
}

// Fungsi yang bisa mengembalikan null (tidak ketemu)
String? cariIsiTambahan(String judul) {
  if (judul == 'Ide aplikasi kasir') {
    return 'Pakai Flutter dan SQLite';
  }
  return null;
}

void main() {
  // Variabel dan tipe data
  String judul = 'Belanja mingguan';
  var isi = 'Beras, telur, sayur'; // tipenya ditebak: String
  int jumlahCatatan = 3;
  double ukuranHuruf = 16.5;
  bool sudahDisimpan = false;
  final dibuat = DateTime(2026, 12, 16);

  print('Judul: $judul');
  print('Isi: $isi');
  print('Jumlah catatan: $jumlahCatatan');
  print('Ukuran huruf: $ukuranHuruf');
  print('Sudah disimpan? $sudahDisimpan');
  print('Dibuat: $dibuat');

  // List: daftar beberapa nilai
  final daftarJudul = <String>[
    'Belanja mingguan',
    'Ide aplikasi kasir',
    'Jadwal servis motor',
  ];
  daftarJudul.add('Resep nasi goreng kampung');
  print('Ada ${daftarJudul.length} catatan:');
  for (final j in daftarJudul) {
    print('- ${ringkas(j, maks: 15)}');
  }

  // Null safety: tanda ? berarti boleh kosong (null)
  String? isiTambahan = cariIsiTambahan(judul);
  print(isiTambahan ?? '(belum ada isi tambahan)');
  print('Panjang isi tambahan: ${isiTambahan?.length}');
}
