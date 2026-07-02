import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfilPenggunaScreen extends StatelessWidget {
  const ProfilPenggunaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.school, color: AppColors.primary),
            const SizedBox(width: 10),
            const Text('Identitas Mahasiswa'),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.marginMobile, AppSpacing.lg, AppSpacing.marginMobile, AppSpacing.xl),
        children: [
          // Kartu identitas admin
          Container(
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              border: Border.all(color: AppColors.outlineVariant),
              borderRadius: BorderRadius.circular(AppRadius.xl),
              boxShadow: const [
                BoxShadow(color: Color(0x0D000000), blurRadius: 8, offset: Offset(0, 2)),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(height: 96, color: AppColors.primary),
                    Positioned(
                      left: AppSpacing.lg,
                      bottom: -40,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AppColors.surfaceContainerLowest, width: 4),
                          color: AppColors.surfaceContainerHigh,
                        ),
                        child: const Icon(Icons.person,
                            color: AppColors.primary, size: 36),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg, 48, AppSpacing.lg, AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Admin Akademik',
                                    style: AppTextStyles.headlineSm),
                                Text('Sistem Informasi Akademik • Staf',
                                    style: AppTextStyles.bodyMd),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.secondaryContainer,
                              borderRadius: BorderRadius.circular(AppRadius.full),
                            ),
                            child: Text('ADMIN',
                                style: AppTextStyles.labelMd.copyWith(
                                    color: AppColors.onSecondaryContainer)),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: [
                          const Icon(Icons.badge, size: 16, color: AppColors.onSurfaceVariant),
                          const SizedBox(width: 6),
                          Text('ID: 2024-8842-AX',
                              style: AppTextStyles.labelMd.copyWith(
                                  color: AppColors.onSurfaceVariant, letterSpacing: 1)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          _GroupTitle('PENGATURAN AKUN'),
          _SettingsCard(items: [
            _SettingsItemData(
              icon: Icons.notifications_outlined,
              title: 'Notifikasi',
              subtitle: 'Push, Email & Peringatan',
              onTap: () => _snack(context, 'Pengaturan notifikasi'),
            ),
            _SettingsItemData(
              icon: Icons.language_outlined,
              title: 'Bahasa',
              subtitle: 'Bahasa Indonesia',
              onTap: () => _snack(context, 'Pengaturan bahasa'),
            ),
            _SettingsItemData(
              icon: Icons.security_outlined,
              title: 'Keamanan',
              subtitle: 'Autentikasi Dua Faktor',
              onTap: () => _snack(context, 'Pengaturan keamanan'),
            ),
          ]),
          const SizedBox(height: AppSpacing.lg),

          _GroupTitle('BANTUAN & INFORMASI'),
          _SettingsCard(items: [
            _SettingsItemData(
              icon: Icons.help_outline,
              title: 'Pusat Bantuan',
              subtitle: 'FAQ dan Obrolan Dukungan',
              onTap: () => _snack(context, 'Pusat bantuan'),
            ),
            _SettingsItemData(
              icon: Icons.info_outline,
              title: 'Tentang Aplikasi',
              subtitle: 'Versi 1.0.0',
              onTap: () => _snack(context, 'Biodata Mahasiswa v1.0.0'),
            ),
          ]),
          const SizedBox(height: AppSpacing.xl),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.error),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.xl)),
              ),
              onPressed: () => _konfirmasiKeluar(context),
              child: Text('Keluar',
                  style: AppTextStyles.headlineSm.copyWith(color: AppColors.error)),
            ),
          ),
        ],
      ),
    );
  }

  void _snack(BuildContext context, String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$pesan (contoh demo)')),
    );
  }

  void _konfirmasiKeluar(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Keluar dari Akun'),
        content: const Text('Apakah Anda yakin ingin keluar dari akun ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              _snack(context, 'Anda telah keluar');
            },
            child: const Text('Keluar', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}

class _GroupTitle extends StatelessWidget {
  final String text;
  const _GroupTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(text,
          style: AppTextStyles.labelMd.copyWith(color: AppColors.secondary)),
    );
  }
}

class _SettingsItemData {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  _SettingsItemData(
      {required this.icon, required this.title, required this.subtitle, required this.onTap});
}

class _SettingsCard extends StatelessWidget {
  final List<_SettingsItemData> items;
  const _SettingsCard({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border.all(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            InkWell(
              onTap: items[i].onTap,
              borderRadius: BorderRadius.vertical(
                top: i == 0 ? const Radius.circular(AppRadius.xl) : Radius.zero,
                bottom: i == items.length - 1
                    ? const Radius.circular(AppRadius.xl)
                    : Radius.zero,
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainer,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Icon(items[i].icon, color: AppColors.primary),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(items[i].title,
                              style: AppTextStyles.bodyLg
                                  .copyWith(fontWeight: FontWeight.w600)),
                          Text(items[i].subtitle, style: AppTextStyles.labelMd.copyWith(fontWeight: FontWeight.w400)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AppColors.outlineVariant),
                  ],
                ),
              ),
            ),
            if (i != items.length - 1) const Divider(height: 1),
          ],
        ],
      ),
    );
  }
}
