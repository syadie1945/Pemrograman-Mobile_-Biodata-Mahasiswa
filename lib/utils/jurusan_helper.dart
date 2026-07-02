import 'package:flutter/material.dart';

/// Mengembalikan ikon representatif untuk sebuah jurusan.
IconData iconUntukJurusan(String jurusan) {
  final j = jurusan.toLowerCase();
  if (j.contains('informatika') || j.contains('komputer')) {
    return Icons.code;
  } else if (j.contains('ekonomi') || j.contains('bisnis') ||
      j.contains('manajemen')) {
    return Icons.account_balance;
  } else if (j.contains('desain') || j.contains('seni')) {
    return Icons.palette;
  } else if (j.contains('bioteknologi') || j.contains('biologi')) {
    return Icons.science;
  } else if (j.contains('hukum')) {
    return Icons.gavel;
  } else if (j.contains('elektro')) {
    return Icons.bolt;
  } else if (j.contains('sipil') || j.contains('arsitektur')) {
    return Icons.architecture;
  } else if (j.contains('kedokteran') || j.contains('kesehatan')) {
    return Icons.local_hospital;
  }
  return Icons.school;
}

/// Daftar pilihan jurusan default untuk dropdown formulir.
const List<String> daftarPilihanJurusan = [
  'Teknik Informatika',
  'Sistem Informasi',
  'Teknik Elektro',
  'Ekonomi Global',
  'Manajemen Bisnis',
  'Desain Media Digital',
  'Bioteknologi',
  'Ilmu Hukum',
  'Teknik Sipil',
  'Kedokteran',
];

const List<String> daftarSemester = [
  '1', '2', '3', '4', '5', '6', '7', '8'
];

const List<String> _namaBulanIndonesia = [
  'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
  'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
];

/// Format tanggal ke format Indonesia, misal "14 Mei 2003", tanpa
/// bergantung pada inisialisasi locale data dari paket intl.
String formatTanggal(DateTime? tanggal) {
  if (tanggal == null) return '-';
  final bulan = _namaBulanIndonesia[tanggal.month - 1];
  return '${tanggal.day} $bulan ${tanggal.year}';
}
