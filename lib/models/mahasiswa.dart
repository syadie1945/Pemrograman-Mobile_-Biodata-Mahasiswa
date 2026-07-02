import 'dart:io';

/// Model data untuk satu mahasiswa.
class Mahasiswa {
  final String id;
  String nama;
  String nim;
  String jurusan;
  String? fotoPath; // path file lokal untuk foto profil
  String telepon;
  String email;
  DateTime? tanggalLahir;
  String jenisKelamin; // 'Laki-laki' atau 'Perempuan'
  String semester;
  double ipk;
  String status; // 'Aktif', 'Cuti', 'Alumni'

  Mahasiswa({
    required this.id,
    required this.nama,
    required this.nim,
    required this.jurusan,
    this.fotoPath,
    this.telepon = '',
    this.email = '',
    this.tanggalLahir,
    this.jenisKelamin = 'Laki-laki',
    this.semester = '1',
    this.ipk = 0.0,
    this.status = 'Aktif',
  });

  /// Membuat salinan objek dengan beberapa field yang diperbarui.
  Mahasiswa copyWith({
    String? nama,
    String? nim,
    String? jurusan,
    String? fotoPath,
    bool hapusFoto = false,
    String? telepon,
    String? email,
    DateTime? tanggalLahir,
    String? jenisKelamin,
    String? semester,
    double? ipk,
    String? status,
  }) {
    return Mahasiswa(
      id: id,
      nama: nama ?? this.nama,
      nim: nim ?? this.nim,
      jurusan: jurusan ?? this.jurusan,
      fotoPath: hapusFoto ? null : (fotoPath ?? this.fotoPath),
      telepon: telepon ?? this.telepon,
      email: email ?? this.email,
      tanggalLahir: tanggalLahir ?? this.tanggalLahir,
      jenisKelamin: jenisKelamin ?? this.jenisKelamin,
      semester: semester ?? this.semester,
      ipk: ipk ?? this.ipk,
      status: status ?? this.status,
    );
  }

  /// Mengembalikan File foto jika path tersedia dan file benar-benar ada.
  File? get fotoFile {
    if (fotoPath == null) return null;
    final file = File(fotoPath!);
    return file.existsSync() ? file : null;
  }

  /// Inisial nama untuk avatar placeholder, misal "Sarah Jenkins" -> "SJ".
  String get inisial {
    final parts = nama.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }
}
