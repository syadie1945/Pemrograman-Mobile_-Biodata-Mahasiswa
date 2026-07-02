import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/mahasiswa.dart';

/// Menyimpan dan mengelola seluruh data mahasiswa di memori aplikasi.
/// Diakses lewat Provider agar semua layar tetap sinkron.
class MahasiswaProvider extends ChangeNotifier {
  final List<Mahasiswa> _daftar = [];
  final _uuid = const Uuid();

  MahasiswaProvider() {
    _seedData();
  }

  List<Mahasiswa> get semua => List.unmodifiable(_daftar);

  /// Daftar jurusan unik yang sedang terdaftar, untuk filter kategori.
  List<String> get daftarJurusan {
    final set = <String>{};
    for (final m in _daftar) {
      set.add(m.jurusan);
    }
    final list = set.toList()..sort();
    return list;
  }

  Mahasiswa? cariById(String id) {
    try {
      return _daftar.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Mencari & memfilter mahasiswa berdasarkan kata kunci dan/atau jurusan.
  List<Mahasiswa> cari({String kataKunci = '', String? jurusan}) {
    final kk = kataKunci.trim().toLowerCase();
    return _daftar.where((m) {
      final cocokKataKunci = kk.isEmpty ||
          m.nama.toLowerCase().contains(kk) ||
          m.nim.toLowerCase().contains(kk);
      final cocokJurusan =
          jurusan == null || jurusan == 'Semua' || m.jurusan == jurusan;
      return cocokKataKunci && cocokJurusan;
    }).toList();
  }

  void tambah(Mahasiswa data) {
    _daftar.insert(0, data);
    notifyListeners();
  }

  Mahasiswa buatId() {
    return Mahasiswa(id: _uuid.v4(), nama: '', nim: '', jurusan: '');
  }

  void perbarui(String id, Mahasiswa dataBaru) {
    final index = _daftar.indexWhere((m) => m.id == id);
    if (index != -1) {
      _daftar[index] = dataBaru;
      notifyListeners();
    }
  }

  void hapus(String id) {
    _daftar.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  void _seedData() {
    _daftar.addAll([
      Mahasiswa(
        id: _uuid.v4(),
        nama: 'Sarah Wijaya',
        nim: '2024091201',
        jurusan: 'Teknik Informatika',
        telepon: '+62 812-3456-7890',
        email: 'sarah.wijaya@university.ac.id',
        tanggalLahir: DateTime(2003, 5, 14),
        jenisKelamin: 'Perempuan',
        semester: '6',
        ipk: 3.88,
        status: 'Aktif',
      ),
      Mahasiswa(
        id: _uuid.v4(),
        nama: 'Marcus Tanuwijaya',
        nim: '2024091202',
        jurusan: 'Ekonomi Global',
        telepon: '+62 813-2233-4455',
        email: 'marcus.tanuwijaya@university.ac.id',
        tanggalLahir: DateTime(2002, 11, 2),
        jenisKelamin: 'Laki-laki',
        semester: '6',
        ipk: 3.55,
        status: 'Aktif',
      ),
      Mahasiswa(
        id: _uuid.v4(),
        nama: 'Elena Putri Rahayu',
        nim: '2024091203',
        jurusan: 'Desain Media Digital',
        telepon: '+62 815-9988-7766',
        email: 'elena.rahayu@university.ac.id',
        tanggalLahir: DateTime(2003, 2, 20),
        jenisKelamin: 'Perempuan',
        semester: '4',
        ipk: 3.72,
        status: 'Aktif',
      ),
      Mahasiswa(
        id: _uuid.v4(),
        nama: 'David Chen Susanto',
        nim: '2024091204',
        jurusan: 'Bioteknologi',
        telepon: '+62 817-1122-3344',
        email: 'david.susanto@university.ac.id',
        tanggalLahir: DateTime(2002, 8, 9),
        jenisKelamin: 'Laki-laki',
        semester: '6',
        ipk: 3.91,
        status: 'Aktif',
      ),
    ]);
  }
}
