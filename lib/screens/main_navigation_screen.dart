import 'package:flutter/material.dart';
import '../widgets/app_bottom_nav.dart';
import 'daftar_mahasiswa_screen.dart';
import 'direktori_screen.dart';
import 'tambah_data_mahasiswa_screen.dart';
import 'profil_pengguna_screen.dart';

/// Shell utama aplikasi: menampung 4 tab (Mahasiswa, Direktori, Tambah,
/// Profil) dengan bottom navigation bar, seperti pada desain asli.
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _indexAktif = 0;
  // Key dipakai untuk memaksa form Tambah Data direset setiap kali dibuka
  // lewat tab (bukan lewat tombol Edit pada detail).
  Key _tambahKey = UniqueKey();

  void _pindahKe(int index) {
    setState(() {
      if (index == 2) {
        _tambahKey = UniqueKey();
      }
      _indexAktif = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final layar = [
      DaftarMahasiswaScreen(onTambahData: () => _pindahKe(2)),
      const DirektoriScreen(),
      TambahDataMahasiswaScreen(key: _tambahKey),
      const ProfilPenggunaScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _indexAktif,
        children: layar,
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _indexAktif,
        onTap: _pindahKe,
      ),
    );
  }
}
