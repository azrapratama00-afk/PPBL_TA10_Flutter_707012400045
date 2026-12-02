class Catatan {
  final int id;
  final String judul;
  final String isi;
  final String tanggal;
  final String kategori;
  final String? createdAt;
  final String? updatedAt;

  Catatan({
    required this.id,
    required this.judul,
    required this.isi,
    required this.tanggal,
    required this.kategori,
    this.createdAt,
    this.updatedAt,
  });

  factory Catatan.fromJson(Map<String, dynamic> json) {
    return Catatan(
      id: int.parse(json['id'].toString()),
      judul: json['judul']?.toString() ?? '',
      isi: json['isi']?.toString() ?? '',
      tanggal: (json['tanggal']?.toString() ?? '').length >= 10
          ? json['tanggal'].toString().substring(0, 10)
          : '',
      kategori: json['kategori']?.toString() ?? 'Lainnya',
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
    );
  }
}
