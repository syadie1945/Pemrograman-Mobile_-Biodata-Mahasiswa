import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/mahasiswa_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/student_card.dart';
import 'detail_biodata_screen.dart';

class DaftarMahasiswaScreen extends StatefulWidget {
  final VoidCallback onTambahData;

  const DaftarMahasiswaScreen({super.key, required this.onTambahData});

  @override
  State<DaftarMahasiswaScreen> createState() => _DaftarMahasiswaScreenState();
}

class _DaftarMahasiswaScreenState extends State<DaftarMahasiswaScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _kataKunci = '';
  String _jurusanTerpilih = 'Semua';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MahasiswaProvider>(
      builder: (context, provider, _) {
        final hasil = provider.cari(
          kataKunci: _kataKunci,
          jurusan: _jurusanTerpilih,
        );
        final kategori = ['Semua', ...provider.daftarJurusan];

        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                const Icon(Icons.school, color: AppColors.primary),
                const SizedBox(width: 10),
                const Text('Identitas Mahasiswa'),
              ],
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.marginMobile),
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.surfaceContainerHigh,
                  child: const Icon(Icons.person, color: AppColors.primary),
                ),
              ),
            ],
          ),
          body: Stack(
            children: [
              CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.marginMobile,
                        AppSpacing.md,
                        AppSpacing.marginMobile,
                        0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: _searchController,
                            onChanged: (v) => setState(() => _kataKunci = v),
                            decoration: InputDecoration(
                              hintText: 'Cari nama atau NIM mahasiswa...',
                              prefixIcon: const Icon(Icons.search,
                                  color: AppColors.outline),
                              filled: true,
                              fillColor: AppColors.surfaceContainerLowest,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 36,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: kategori.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(width: 8),
                              itemBuilder: (context, i) {
                                final k = kategori[i];
                                final selected = k == _jurusanTerpilih;
                                return ChoiceChip(
                                  label: Text(k),
                                  selected: selected,
                                  showCheckmark: false,
                                  labelStyle: AppTextStyles.labelMd.copyWith(
                                    color: selected
                                        ? AppColors.onSecondaryContainer
                                        : AppColors.onSurfaceVariant,
                                  ),
                                  backgroundColor: AppColors.surfaceContainer,
                                  selectedColor: AppColors.secondaryContainer,
                                  side: BorderSide.none,
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(AppRadius.full),
                                  ),
                                  onSelected: (_) =>
                                      setState(() => _jurusanTerpilih = k),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                        ],
                      ),
                    ),
                  ),
                  if (hasil.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: _EmptyState(onTambah: widget.onTambahData),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.marginMobile,
                        0,
                        AppSpacing.marginMobile,
                        120,
                      ),
                      sliver: SliverList.separated(
                        itemCount: hasil.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: AppSpacing.md),
                        itemBuilder: (context, i) {
                          final m = hasil[i];
                          return StudentCard(
                            mahasiswa: m,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      DetailBiodataScreen(mahasiswaId: m.id),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                ],
              ),
              Positioned(
                right: AppSpacing.marginMobile,
                bottom: 16,
                child: FloatingActionButton(
                  backgroundColor: AppColors.secondary,
                  foregroundColor: AppColors.onSecondary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  onPressed: widget.onTambahData,
                  child: const Icon(Icons.person_add),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onTambah;
  const _EmptyState({required this.onTambah});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_off, size: 56, color: AppColors.outlineVariant),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Mahasiswa tidak ditemukan',
              style: AppTextStyles.headlineSm,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Coba ubah kata kunci pencarian atau kategori jurusan.',
              style: AppTextStyles.bodyMd,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            OutlinedButton.icon(
              onPressed: onTambah,
              icon: const Icon(Icons.person_add),
              label: const Text('Tambah Data Mahasiswa'),
            ),
          ],
        ),
      ),
    );
  }
}
