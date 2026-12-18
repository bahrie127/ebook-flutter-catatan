import 'package:material_ui/material_ui.dart';

import '../data/database_helper.dart';
import '../models/catatan.dart';
import 'form_catatan_page.dart';

class DaftarCatatanPage extends StatefulWidget {
  const DaftarCatatanPage({super.key});

  @override
  State<DaftarCatatanPage> createState() => _DaftarCatatanPageState();
}

class _DaftarCatatanPageState extends State<DaftarCatatanPage> {
  final _db = DatabaseHelper.instance;
  List<Catatan> _daftar = [];
  String _cari = '';
  bool _memuat = true;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  // Ambil catatan dari database, lalu gambar ulang layar
  Future<void> _muat() async {
    final data = await _db.semua(cari: _cari);
    if (!mounted) {
      return;
    }
    setState(() {
      _daftar = data;
      _memuat = false;
    });
  }

  Future<void> _tambah() async {
    final baru = await Navigator.push<Catatan>(
      context,
      MaterialPageRoute(builder: (context) => const FormCatatanPage()),
    );
    if (baru == null) {
      return;
    }
    await _db.tambah(baru);
    await _muat();
  }

  Future<void> _ubah(Catatan catatan) async {
    final hasil = await Navigator.push<Catatan>(
      context,
      MaterialPageRoute(
        builder: (context) => FormCatatanPage(catatan: catatan),
      ),
    );
    if (hasil == null) {
      return;
    }
    await _db.ubah(hasil);
    await _muat();
  }

  Future<void> _hapus(Catatan catatan) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus catatan?'),
        content: Text('"${catatan.judul}" akan dihapus permanen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yakin != true) {
      return;
    }
    await _db.hapus(catatan.id!);
    await _muat();
  }

  String _formatTanggal(DateTime t) => '${t.day}/${t.month}/${t.year}';

  Widget _isiDaftar() {
    if (_memuat) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_daftar.isEmpty) {
      return Center(
        child: Text(
          _cari.isEmpty
              ? 'Belum ada catatan.\nTekan tombol + untuk menambah.'
              : 'Tidak ada catatan yang cocok.',
          textAlign: TextAlign.center,
        ),
      );
    }
    return ListView.builder(
      itemCount: _daftar.length,
      itemBuilder: (context, index) {
        final catatan = _daftar[index];
        return ListTile(
          title: Text(catatan.judul),
          subtitle: Text(
            '${_formatTanggal(catatan.tanggal)} · ${catatan.isi}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          onTap: () => _ubah(catatan),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Hapus',
            onPressed: () => _hapus(catatan),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catatan')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Cari catatan',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (nilai) {
                _cari = nilai.trim();
                _muat();
              },
            ),
          ),
          Expanded(child: _isiDaftar()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _tambah,
        tooltip: 'Tambah catatan',
        child: const Icon(Icons.add),
      ),
    );
  }
}
