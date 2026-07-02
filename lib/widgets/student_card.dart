import 'package:flutter/material.dart';
import '../models/mahasiswa.dart';
import '../theme/app_theme.dart';
import '../utils/jurusan_helper.dart';

/// Kartu ringkas untuk menampilkan satu mahasiswa pada daftar.
class StudentCard extends StatelessWidget {
  final Mahasiswa mahasiswa;
  final VoidCallback onTap;

  const StudentCard({
    super.key,
    required this.mahasiswa,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(AppRadius.xl),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.outlineVariant),
            borderRadius: BorderRadius.circular(AppRadius.xl),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0D000000),
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _Avatar(mahasiswa: mahasiswa),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            mahasiswa.nama,
                            style: AppTextStyles.headlineSm
                                .copyWith(color: AppColors.primary),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(Icons.chevron_right,
                            color: AppColors.outlineVariant),
                      ],
                    ),
                    Text(
                      'NIM: ${mahasiswa.nim}',
                      style: AppTextStyles.bodyMd
                          .copyWith(color: AppColors.outline),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(iconUntukJurusan(mahasiswa.jurusan),
                              size: 14, color: AppColors.onSurfaceVariant),
                          const SizedBox(width: 6),
                          Text(
                            mahasiswa.jurusan,
                            style: AppTextStyles.labelSm
                                .copyWith(color: AppColors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final Mahasiswa mahasiswa;
  const _Avatar({required this.mahasiswa});

  @override
  Widget build(BuildContext context) {
    final foto = mahasiswa.fotoFile;
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.secondary.withOpacity(0.1), width: 2),
        color: AppColors.surfaceContainerHigh,
        image: foto != null
            ? DecorationImage(image: FileImage(foto), fit: BoxFit.cover)
            : null,
      ),
      child: foto == null
          ? Center(
              child: Text(
                mahasiswa.inisial,
                style: AppTextStyles.headlineSm
                    .copyWith(color: AppColors.primary),
              ),
            )
          : null,
    );
  }
}
