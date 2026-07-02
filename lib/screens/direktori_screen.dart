import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/mahasiswa_provider.dart';
import '../models/mahasiswa.dart';
import '../theme/app_theme.dart';
import '../utils/jurusan_helper.dart';
import 'detail_biodata_screen.dart';

/// Menampilkan seluruh mahasiswa terkelompok alfabetis berdasarkan
/// huruf awal nama, cocok sebagai referensi direktori kampus.
class DirektoriScreen extends StatelessWidget {
  const DirektoriScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MahasiswaProvider>(
      builder: (context, provider, _) {
        final data = [...provider.semua]
          ..sort((a, b) => a.nama.toLowerCase().compareTo(b.nama.toLowerCase()));

        final Map<String, List<Mahasiswa>> grup = {};
        for (final m in data) {
          final huruf = m.nama.isNotEmpty ? m.nama[0].toUpperCase() : '#';
          grup.putIfAbsent(huruf, () => []).add(m);
        }
        final hurufUrut = grup.keys.toList()..sort();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Direktori Mahasiswa'),
          ),
          body: data.isEmpty
              ? Center(
                  child: Text('Belum ada data mahasiswa',
                      style: AppTextStyles.bodyLg),
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.marginMobile,
                    AppSpacing.md,
                    AppSpacing.marginMobile,
                    120,
                  ),
                  children: [
                    for (final huruf in hurufUrut) ...[
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 4, bottom: 8, top: 12),
                        child: Text(
                          huruf,
                          style: AppTextStyles.labelMd
                              .copyWith(color: AppColors.secondary),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLowest,
                          border: Border.all(color: AppColors.outlineVariant),
                          borderRadius: BorderRadius.circular(AppRadius.xl),
                        ),
                        child: Column(
                          children: [
                            for (int i = 0; i < grup[huruf]!.length; i++) ...[
                              _DirectoryRow(
                                mahasiswa: grup[huruf]![i],
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => DetailBiodataScreen(
                                          mahasiswaId: grup[huruf]![i].id),
                                    ),
                                  );
                                },
                              ),
                              if (i != grup[huruf]!.length - 1)
                                const Divider(height: 1),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
        );
      },
    );
  }
}

class _DirectoryRow extends StatelessWidget {
  final Mahasiswa mahasiswa;
  final VoidCallback onTap;
  const _DirectoryRow({required this.mahasiswa, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg, vertical: AppSpacing.md),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(iconUntukJurusan(mahasiswa.jurusan),
                  color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(mahasiswa.nama,
                      style: AppTextStyles.bodyLg
                          .copyWith(fontWeight: FontWeight.w600)),
                  Text('${mahasiswa.jurusan} • NIM ${mahasiswa.nim}',
                      style: AppTextStyles.labelMd
                          .copyWith(color: AppColors.onSurfaceVariant, fontWeight: FontWeight.w400)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.outlineVariant),
          ],
        ),
      ),
    );
  }
}
