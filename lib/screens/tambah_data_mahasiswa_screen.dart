import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../data/mahasiswa_provider.dart';
import '../models/mahasiswa.dart';
import '../theme/app_theme.dart';
import '../utils/jurusan_helper.dart';

/// Formulir untuk menambah mahasiswa baru, atau mengedit data yang sudah
/// ada jika [mahasiswaId] diisi.
class TambahDataMahasiswaScreen extends StatefulWidget {
  final String? mahasiswaId;
  const TambahDataMahasiswaScreen({super.key, this.mahasiswaId});

  @override
  State<TambahDataMahasiswaScreen> createState() =>
      _TambahDataMahasiswaScreenState();
}

class _TambahDataMahasiswaScreenState
    extends State<TambahDataMahasiswaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _teleponController = TextEditingController();
  final _emailController = TextEditingController();
  final _ipkController = TextEditingController();

  String? _jurusan;
  String _semester = '1';
  String _jenisKelamin = 'Laki-laki';
  DateTime? _tanggalLahir;
  String? _fotoPath;
  bool _sedangMenyimpan = false;

  bool get _modeEdit => widget.mahasiswaId != null;

  @override
  void initState() {
    super.initState();
    if (_modeEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _muatDataAwal());
    }
  }

  void _muatDataAwal() {
    final provider = context.read<MahasiswaProvider>();
    final m = provider.cariById(widget.mahasiswaId!);
    if (m == null) return;
    setState(() {
      _namaController.text = m.nama;
      _nimController.text = m.nim;
      _teleponController.text = m.telepon;
      _emailController.text = m.email;
      _ipkController.text = m.ipk == 0 ? '' : m.ipk.toString();
      _jurusan = daftarPilihanJurusan.contains(m.jurusan) ? m.jurusan : null;
      _semester = m.semester;
      _jenisKelamin = m.jenisKelamin;
      _tanggalLahir = m.tanggalLahir;
      _fotoPath = m.fotoPath;
    });
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _teleponController.dispose();
    _emailController.dispose();
    _ipkController.dispose();
    super.dispose();
  }

  Future<void> _pilihFoto(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final XFile? file = await picker.pickImage(
        source: source,
        maxWidth: 800,
        imageQuality: 85,
      );
      if (file != null) {
        setState(() => _fotoPath = file.path);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Tidak dapat mengambil foto: $e')),
      );
    }
  }

  Future<void> _pilihTanggalLahir() async {
    final sekarang = DateTime.now();
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tanggalLahir ?? DateTime(2003, 1, 1),
      firstDate: DateTime(1980),
      lastDate: sekarang,
    );
    if (hasil != null) {
      setState(() => _tanggalLahir = hasil);
    }
  }

  void _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    if (_jurusan == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Silakan pilih jurusan terlebih dahulu')),
      );
      return;
    }

    setState(() => _sedangMenyimpan = true);
    await Future.delayed(const Duration(milliseconds: 600));

    final provider = context.read<MahasiswaProvider>();
    final ipk = double.tryParse(_ipkController.text.replaceAll(',', '.')) ?? 0.0;

    if (_modeEdit) {
      final lama = provider.cariById(widget.mahasiswaId!)!;
      final baru = lama.copyWith(
        nama: _namaController.text.trim(),
        nim: _nimController.text.trim(),
        jurusan: _jurusan!,
        fotoPath: _fotoPath,
        hapusFoto: _fotoPath == null,
        telepon: _teleponController.text.trim(),
        email: _emailController.text.trim(),
        tanggalLahir: _tanggalLahir,
        jenisKelamin: _jenisKelamin,
        semester: _semester,
        ipk: ipk,
      );
      provider.perbarui(widget.mahasiswaId!, baru);
    } else {
      final baru = provider.buatId().copyWith(
            nama: _namaController.text.trim(),
            nim: _nimController.text.trim(),
            jurusan: _jurusan!,
            fotoPath: _fotoPath,
            telepon: _teleponController.text.trim(),
            email: _emailController.text.trim(),
            tanggalLahir: _tanggalLahir,
            jenisKelamin: _jenisKelamin,
            semester: _semester,
            ipk: ipk,
          );
      provider.tambah(baru);
    }

    if (!mounted) return;
    setState(() => _sedangMenyimpan = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_modeEdit ? 'Data berhasil diperbarui' : 'Data mahasiswa berhasil disimpan'),
        backgroundColor: AppColors.success,
      ),
    );
    Navigator.of(context).pop();
  }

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
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.marginMobile, AppSpacing.md, AppSpacing.marginMobile, AppSpacing.xl),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _modeEdit ? 'Edit Data Mahasiswa' : 'Tambah Mahasiswa Baru',
                style: AppTextStyles.headlineSm.copyWith(color: AppColors.primary),
              ),
              const SizedBox(height: 4),
              Text(
                'Lengkapi formulir berikut untuk membuat kredensial identitas digital.',
                style: AppTextStyles.bodyMd,
              ),
              const SizedBox(height: AppSpacing.md),

              // Foto
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  border: Border.all(color: AppColors.outlineVariant),
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.surfaceContainerHigh,
                        border: Border.all(color: AppColors.primary, width: 2),
                        image: _fotoPath != null
                            ? DecorationImage(
                                image: FileImage(File(_fotoPath!)),
                                fit: BoxFit.cover)
                            : null,
                      ),
                      child: _fotoPath == null
                          ? const Icon(Icons.person,
                              size: 40, color: AppColors.outline)
                          : null,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.onPrimary,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(AppRadius.md)),
                          ),
                          onPressed: () => _pilihFoto(ImageSource.camera),
                          icon: const Icon(Icons.photo_camera, size: 18),
                          label: const Text('Ambil Foto'),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.primary,
                            side: const BorderSide(color: AppColors.outline),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(AppRadius.md)),
                          ),
                          onPressed: () => _pilihFoto(ImageSource.gallery),
                          icon: const Icon(Icons.upload, size: 18),
                          label: const Text('Unggah'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('Format JPG atau PNG. Maks 2MB.',
                        style: AppTextStyles.labelSm, textAlign: TextAlign.center),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              _label('Nama Lengkap'),
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(hintText: 'contoh: Jonathan Aris'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Nama tidak boleh kosong'
                    : null,
              ),
              const SizedBox(height: AppSpacing.md),

              _label('Nomor Induk Mahasiswa (NIM)'),
              TextFormField(
                controller: _nimController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(hintText: 'contoh: 2109012345'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'NIM tidak boleh kosong'
                    : null,
              ),
              const SizedBox(height: AppSpacing.md),

              _label('Jurusan'),
              DropdownButtonFormField<String>(
                value: _jurusan,
                decoration: const InputDecoration(hintText: 'Pilih jurusan'),
                items: daftarPilihanJurusan
                    .map((j) => DropdownMenuItem(value: j, child: Text(j)))
                    .toList(),
                onChanged: (v) => setState(() => _jurusan = v),
                validator: (v) => v == null ? 'Pilih jurusan' : null,
              ),
              const SizedBox(height: AppSpacing.md),

              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: _pilihTanggalLahir,
                      child: AbsorbPointer(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _label('Tanggal Lahir'),
                            TextFormField(
                              controller: TextEditingController(
                                  text: formatTanggal(_tanggalLahir) == '-'
                                      ? ''
                                      : formatTanggal(_tanggalLahir)),
                              decoration: const InputDecoration(
                                hintText: 'Pilih tanggal',
                                suffixIcon: Icon(Icons.calendar_today, size: 18),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('Jenis Kelamin'),
                        DropdownButtonFormField<String>(
                          value: _jenisKelamin,
                          items: const [
                            DropdownMenuItem(
                                value: 'Laki-laki', child: Text('Laki-laki')),
                            DropdownMenuItem(
                                value: 'Perempuan', child: Text('Perempuan')),
                          ],
                          onChanged: (v) =>
                              setState(() => _jenisKelamin = v ?? 'Laki-laki'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('Semester'),
                        DropdownButtonFormField<String>(
                          value: _semester,
                          items: daftarSemester
                              .map((s) =>
                                  DropdownMenuItem(value: s, child: Text('Semester $s')))
                              .toList(),
                          onChanged: (v) => setState(() => _semester = v ?? '1'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('IPK'),
                        TextFormField(
                          controller: _ipkController,
                          keyboardType:
                              const TextInputType.numberWithOptions(decimal: true),
                          decoration: const InputDecoration(hintText: 'contoh: 3.75'),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) return null;
                            final val = double.tryParse(v.replaceAll(',', '.'));
                            if (val == null || val < 0 || val > 4) {
                              return 'IPK 0.00 - 4.00';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('Nomor Telepon'),
                        TextFormField(
                          controller: _teleponController,
                          keyboardType: TextInputType.phone,
                          decoration:
                              const InputDecoration(hintText: '+62 812-XXXX-XXXX'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('Email Kampus'),
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration:
                              const InputDecoration(hintText: 'mahasiswa@univ.ac.id'),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) return null;
                            if (!v.contains('@')) return 'Email tidak valid';
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        _sedangMenyimpan ? AppColors.outline : AppColors.primary,
                    foregroundColor: AppColors.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.xl)),
                  ),
                  onPressed: _sedangMenyimpan ? null : _simpan,
                  icon: _sedangMenyimpan
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        )
                      : const Icon(Icons.save),
                  label: Text(
                    _sedangMenyimpan
                        ? 'Menyimpan...'
                        : (_modeEdit ? 'Perbarui Data' : 'Simpan Data'),
                    style: AppTextStyles.headlineSm.copyWith(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(text, style: AppTextStyles.labelMd),
      );
}
