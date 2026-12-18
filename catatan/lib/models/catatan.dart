class Catatan {
  final int? id;
  final String judul;
  final String isi;
  final DateTime tanggal;

  const Catatan({
    this.id,
    required this.judul,
    required this.isi,
    required this.tanggal,
  });

  // Catatan -> Map (nanti disimpan ke database)
  Map<String, Object?> toMap() {
    return {
      'id': id,
      'judul': judul,
      'isi': isi,
      'tanggal': tanggal.toIso8601String(),
    };
  }

  // Map (dari database) -> Catatan
  factory Catatan.fromMap(Map<String, Object?> map) {
    return Catatan(
      id: map['id'] as int?,
      judul: map['judul'] as String,
      isi: map['isi'] as String,
      tanggal: DateTime.parse(map['tanggal'] as String),
    );
  }
}
