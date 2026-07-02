# Biodata Mahasiswa — Aplikasi Flutter

Aplikasi mobile "Kartu Identitas Digital Mahasiswa" hasil implementasi dari desain
Stitch (5 layar: Daftar Mahasiswa, Detail Biodata, Tambah/Edit Data, Direktori,
dan Profil Pengguna). Seluruh antarmuka menggunakan Bahasa Indonesia.

## Fitur

- **Daftar Mahasiswa** — pencarian nama/NIM, filter kategori jurusan, kartu mahasiswa.
- **Direktori** — daftar seluruh mahasiswa terkelompok alfabetis.
- **Detail Biodata** — kartu identitas, info pribadi, info akademik, kontak,
  aksi Unduh Kartu ID & Edit Profil, serta hapus data.
- **Tambah / Edit Data Mahasiswa** — formulir lengkap dengan pengambilan foto
  (kamera/galeri), validasi, dan penyimpanan data.
- **Profil Pengguna** — kartu identitas admin, pengaturan akun, dan tombol keluar.

Data disimpan di memori aplikasi (state management dengan `provider`) sehingga
sudah bisa langsung dicoba tanpa backend. Untuk kebutuhan produksi, silakan
sambungkan `MahasiswaProvider` (lib/data/mahasiswa_provider.dart) ke API atau
database (mis. Firebase, REST API, atau SQLite).

## Struktur Proyek

```
lib/
├── main.dart                       # Entry point aplikasi
├── theme/app_theme.dart            # Warna, tipografi, tema Material 3
├── models/mahasiswa.dart           # Model data Mahasiswa
├── data/mahasiswa_provider.dart    # State management (CRUD) & data contoh
├── utils/jurusan_helper.dart       # Helper ikon jurusan & format tanggal
├── widgets/
│   ├── student_card.dart           # Kartu mahasiswa pada daftar
│   └── app_bottom_nav.dart         # Bottom navigation bar
└── screens/
    ├── main_navigation_screen.dart # Shell + bottom nav (4 tab)
    ├── daftar_mahasiswa_screen.dart
    ├── direktori_screen.dart
    ├── detail_biodata_screen.dart
    ├── tambah_data_mahasiswa_screen.dart
    └── profil_pengguna_screen.dart
```

## Cara Menjalankan di Android Studio

Karena proyek ini dibuat di luar Flutter SDK (tanpa folder native `android/`
dan `ios/`), langkah pertama adalah membuat folder platform tersebut dengan
Flutter CLI, baru kemudian membuka project di Android Studio.

### 1. Prasyarat
- **Flutter SDK** sudah terpasang dan `flutter doctor` tanpa error kritis.
- **Android Studio** dengan plugin **Flutter** dan **Dart** terpasang
  (Settings/Preferences → Plugins → cari "Flutter", install juga akan
  otomatis memasang plugin Dart).
- Emulator Android sudah dibuat (Device Manager) atau HP fisik dengan
  USB Debugging aktif.

### 2. Ekstrak & lengkapi folder native
Buka terminal, masuk ke folder hasil ekstrak proyek ini, lalu jalankan:

```bash
cd biodata_mahasiswa
flutter create .
```

Perintah ini **tidak akan menimpa** `lib/` dan `pubspec.yaml` yang sudah ada;
Flutter hanya akan menambahkan folder `android/`, `ios/`, `web/`, dll. yang
memang belum ada.

### 3. Ambil dependency
```bash
flutter pub get
```

### 4. Tambahkan izin kamera (Android)
Buka `android/app/src/main/AndroidManifest.xml`, tambahkan baris berikut
tepat sebelum tag `<application ...>`:

```xml
<uses-permission android:name="android.permission.CAMERA" />
```

(Izin galeri/foto pada Android modern sudah ditangani otomatis oleh
plugin `image_picker` melalui Photo Picker bawaan sistem.)

### 5. Buka di Android Studio
- File → Open... → pilih folder `biodata_mahasiswa`.
- Tunggu proses "Pub get" & indexing selesai.
- Pilih target device di toolbar (emulator atau HP).
- Klik tombol **Run** (▶) atau tekan `Shift + F10`.

Atau lewat terminal:
```bash
flutter run
```

## Catatan
- Foto profil yang diambil/diunggah disimpan sebagai path file lokal di
  penyimpanan sementara perangkat (berlaku selama sesi aplikasi berjalan).
- Tombol "Unduh Kartu ID" dan beberapa menu di halaman Profil (Notifikasi,
  Bahasa, Keamanan, dll.) saat ini masih berupa contoh/demo — silakan
  kembangkan sesuai kebutuhan nyata Anda.
