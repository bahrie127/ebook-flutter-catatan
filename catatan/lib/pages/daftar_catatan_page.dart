import 'package:material_ui/material_ui.dart';

import '../models/catatan.dart';
import 'form_catatan_page.dart';

class DaftarCatatanPage extends StatefulWidget {
  const DaftarCatatanPage({super.key});

  @override
  State<DaftarCatatanPage> createState() => _DaftarCatatanPageState();
}

class _DaftarCatatanPageState extends State<DaftarCatatanPage> {
  // Data masih di memori: hilang saat aplikasi ditutup
  final List<Catatan> _daftar = [];

  Future<void> _tambah() async {
    final baru = await Navigator.push<Catatan>(
      context,
      MaterialPageRoute(builder: (context) => const FormCatatanPage()),
    );
    if (baru == null) {
      return;
    }
    setState(() {
      _daftar.insert(0, baru);
    });
  }

  Future<void> _ubah(int index) async {
    final hasil = await Navigator.push<Catatan>(
      context,
      MaterialPageRoute(
        builder: (context) => FormCatatanPage(catatan: _daftar[index]),
      ),
    );
    if (hasil == null) {
      return;
    }
    setState(() {
      _daftar[index] = hasil;
    });
  }

  String _formatTanggal(DateTime t) => '${t.day}/${t.month}/${t.year}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catatan')),
      body: _daftar.isEmpty
          ? const Center(
              child: Text(
                'Belum ada catatan.\nTekan tombol + untuk menambah.',
                textAlign: TextAlign.center,
              ),
            )
          : ListView.builder(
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
                  onTap: () => _ubah(index),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _tambah,
        tooltip: 'Tambah catatan',
        child: const Icon(Icons.add),
      ),
    );
  }
}
