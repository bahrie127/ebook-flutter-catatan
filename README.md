# Kode ebook "Ngoding Flutter Bareng AI"

Kode lengkap aplikasi **Catatan** dari ebook gratis *Ngoding Flutter Bareng AI — Mulai dari Nol di Windows: Cara Manual &
Dibantu AI sampai Aplikasi Catatan Jalan di HP* karya Saiful Bahri ([JagoFlutter](https://jagoflutter.com)).

Kode di sini sama dengan kode di buku. Dibuat dan diuji dengan **Flutter 3.50.3 (stable) / Dart 3.14.3** di Windows 11:
setiap tag lolos `flutter analyze` tanpa masalah, dan tag `bab-09` berhasil `flutter build apk --split-per-abi`.

## Isi

| Folder | Bab | Isi |
|---|---|---|
| `catatan/` | 6–9 | Aplikasi Catatan cara manual: model, daftar & form dengan `setState`, database SQLite (`sqflite`), ikon & APK |
| `catatan/latihan/` | 6 | Latihan Dart (`dart run latihan/dasar.dart`) |
| `catatan/assets/` | 9 | Ikon contoh: `ikon.png` (ikon penuh) dan `ikon_depan.png` (lapisan depan ikon adaptif), 1024 × 1024 |
| `catatan_ai/` | 11 | Aplikasi Catatan versi dibantu AI |

## Kode per bab

Setiap bab punya *tag*, jadi kamu bisa melihat kode persis seperti di akhir bab itu:

| Tag | Akhir bab |
|---|---|
| `bab-06` | Bab 6 — Dart secukupnya (model `Catatan`) |
| `bab-07` | Bab 7 — Tampilan daftar & form dengan `setState` (data masih di memori) |
| `bab-08` | Bab 8 — Menyimpan catatan di database lokal |
| `bab-09` | Bab 9 — Nama aplikasi, ikon, dan APK |
| `bab-11-ai` | Bab 11 — Versi dibantu AI |

```bash
git clone https://github.com/bahrie127/ebook-flutter-catatan.git
cd ebook-flutter-catatan
git checkout bab-08        # lihat kode akhir Bab 8
git checkout main          # kembali ke versi terakhir
```

Di GitHub, pilih tag lewat tombol **main** (pemilih branch/tag) di atas daftar berkas.

## Menjalankan

Repo ini hanya berisi kode yang kamu tulis di buku (folder `lib`, `pubspec.yaml`, ikon). Folder platform (`android/` dan
lainnya) dibuat ulang oleh Flutter:

```powershell
cd catatan
flutter create . --platforms=android   # membuat folder android tanpa menimpa lib/ dan AndroidManifest.xml
Remove-Item test\widget_test.dart      # uji bawaan masih memakai MyApp (Bab 7 langkah 5–8)
flutter pub get
flutter run                            # jalankan di emulator atau HP Android
```

`sqflite` hanya jalan di Android/iOS, **tidak di Chrome**. Jalankan di emulator atau HP (lihat Bab 9 dan Bab 12).

Untuk ikon (Bab 9), setelah `flutter create .`:

```bash
dart run flutter_launcher_icons
```

## Unduh ikon saja

- [ikon.png](https://raw.githubusercontent.com/bahrie127/ebook-flutter-catatan/main/catatan/assets/ikon.png)
- [ikon_depan.png](https://raw.githubusercontent.com/bahrie127/ebook-flutter-catatan/main/catatan/assets/ikon_depan.png)

Klik kanan → *Save link as*, lalu simpan ke folder `assets` proyekmu.

## Lisensi

Kode di repo ini berlisensi MIT (lihat `LICENSE`): bebas dipakai, diubah, dan dipakai untuk proyekmu sendiri. Ebooknya
gratis dan boleh dibagikan tanpa diubah; dapatkan di [jagoflutter.com](https://jagoflutter.com).
