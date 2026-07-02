import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/mahasiswa_provider.dart';
import '../models/mahasiswa.dart';
import '../theme/app_theme.dart';
import '../utils/jurusan_helper.dart';
import 'tambah_data_mahasiswa_screen.dart';

class DetailBiodataScreen extends StatelessWidget {
  final String mahasiswaId;
  const DetailBiodataScreen({super.key, required this.mahasiswaId});

  @override
  Widget build(BuildContext context) {
    return Consumer<MahasiswaProvider>(
      builder: (context, provider, _) {
        final m = provider.cariById(mahasiswaId);
        if (m == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Detail Biodata')),
            body: Center(
              child: Text('Data mahasiswa tidak ditemukan.',
                  style: AppTextStyles.bodyLg),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Identitas Mahasiswa'),
            actions: [
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert, color: AppColors.primary),
                onSelected: (value) {
                  if (value == 'hapus') {
                    _konfirmasiHapus(context, provider, m);
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: 'hapus',
                    child: Row(
                      children: [
                        Icon(Icons.delete_outline, color: AppColors.error),
                        SizedBox(width: 8),
                        Text('Hapus Data'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 4),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.only(bottom: AppSpacing.xl),
            children: [
              _IdentityCard(mahasiswa: m),
              const SizedBox(height: AppSpacing.md),
              _InfoSection(
                title: 'Info Pribadi',
                icon: Icons.person,
                children: [
                  _InfoRow(label: 'NIM', value: m.nim, tebal: true),
                  Row(
                    children: [
                      Expanded(
                        child: _InfoRow(
                            label: 'Tanggal Lahir',
                            value: formatTanggal(m.tanggalLahir)),
                      ),
                      Expanded(
                        child: _InfoRow(
                            label: 'Jenis Kelamin', value: m.jenisKelamin),
                      ),
                    ],
                  ),
                ],
              ),
              _InfoSection(
                title: 'Info Akademik',
                icon: Icons.history_edu,
                children: [
                  _InfoRow(label: 'Jurusan', value: m.jurusan),
                  Row(
                    children: [
                      Expanded(
                        child:
                            _InfoRow(label: 'Semester', value: m.semester),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('IPK', style: AppTextStyles.labelMd),
                              const SizedBox(height: 4),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    m.ipk.toStringAsFixed(2),
                                    style: AppTextStyles.bodyLg.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.secondary),
                                  ),
                                  const SizedBox(width: 4),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 2),
                                    child: Text('/ 4.00',
                                        style: AppTextStyles.labelSm),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              _InfoSection(
                title: 'Kontak',
                icon: Icons.contact_mail,
                children: [
                  _ContactRow(
                    icon: Icons.mail_outline,
                    label: 'Alamat Email',
                    value: m.email.isEmpty ? '-' : m.email,
                  ),
                  _ContactRow(
                    icon: Icons.call_outlined,
                    label: 'Telepon',
                    value: m.telepon.isEmpty ? '-' : m.telepon,
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.marginMobile, AppSpacing.lg, AppSpacing.marginMobile, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.onPrimary,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Kartu ID digital sedang diunduh...')),
                          );
                        },
                        icon: const Icon(Icons.download),
                        label: const Text('Unduh Kartu ID'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.secondary,
                          side: const BorderSide(color: AppColors.secondary),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => TambahDataMahasiswaScreen(
                                  mahasiswaId: m.id),
                            ),
                          );
                        },
                        icon: const Icon(Icons.edit_outlined),
                        label: const Text('Edit Profil'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _konfirmasiHapus(
      BuildContext context, MahasiswaProvider provider, Mahasiswa m) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Data Mahasiswa'),
        content: Text(
            'Apakah Anda yakin ingin menghapus data ${m.nama}? Tindakan ini tidak dapat dibatalkan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              provider.hapus(m.id);
              Navigator.of(ctx).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Hapus', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}

class _IdentityCard extends StatelessWidget {
  final Mahasiswa mahasiswa;
  const _IdentityCard({required this.mahasiswa});

  @override
  Widget build(BuildContext context) {
    final foto = mahasiswa.fotoFile;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.marginMobile, AppSpacing.md, AppSpacing.marginMobile, 0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(color: AppColors.outlineVariant),
          boxShadow: const [
            BoxShadow(
                color: Color(0x0D000000), blurRadius: 12, offset: Offset(0, 4)),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 110,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [AppColors.primaryContainer, AppColors.primary],
                    ),
                  ),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Icon(Icons.school,
                          size: 64,
                          color: AppColors.onPrimary.withOpacity(0.1)),
                    ),
                  ),
                ),
              ],
            ),
            Transform.translate(
              offset: const Offset(0, -56),
              child: Column(
                children: [
                  Container(
                    width: 112,
                    height: 112,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: AppColors.surfaceContainerLowest, width: 4),
                      color: AppColors.surfaceContainerHigh,
                      image: foto != null
                          ? DecorationImage(
                              image: FileImage(foto), fit: BoxFit.cover)
                          : null,
                      boxShadow: const [
                        BoxShadow(
                            color: Color(0x1A000000),
                            blurRadius: 8,
                            offset: Offset(0, 2)),
                      ],
                    ),
                    child: foto == null
                        ? Center(
                            child: Text(
                              mahasiswa.inisial,
                              style: AppTextStyles.headlineMd
                                  .copyWith(color: AppColors.primary),
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(height: 8),
                  Text(mahasiswa.nama, style: AppTextStyles.headlineMd.copyWith(color: AppColors.primary)),
                  const SizedBox(height: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.secondaryContainer,
                      borderRadius: BorderRadius.circular(AppRadius.full),
                    ),
                    child: Text(
                      'Mahasiswa ${mahasiswa.status}',
                      style: AppTextStyles.labelMd
                          .copyWith(color: AppColors.onSecondaryContainer),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _InfoSection(
      {required this.title, required this.icon, required this.children});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.marginMobile, AppSpacing.md, AppSpacing.marginMobile, 0),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          border: Border.all(color: AppColors.outlineVariant),
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.secondary),
                const SizedBox(width: 8),
                Text(title,
                    style:
                        AppTextStyles.headlineSm.copyWith(color: AppColors.primary)),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Divider(height: 1),
            ),
            ...List.generate(children.length * 2 - 1, (i) {
              if (i.isOdd) return const SizedBox(height: AppSpacing.md);
              return children[i ~/ 2];
            }),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool tebal;
  const _InfoRow({required this.label, required this.value, this.tebal = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.labelMd),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTextStyles.bodyLg.copyWith(
              fontWeight: tebal ? FontWeight.w600 : FontWeight.w400),
        ),
      ],
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _ContactRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.surfaceContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.secondary, size: 20),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTextStyles.labelMd),
              Text(value, style: AppTextStyles.bodyLg),
            ],
          ),
        ),
      ],
    );
  }
}
