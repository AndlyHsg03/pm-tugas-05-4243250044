# Halaman Menu UMKM Kuliner Medan

Aplikasi Flutter satu halaman untuk menampilkan informasi usaha kuliner **Dapur Opung Medan**. Pengunjung dapat melihat deskripsi usaha, informasi kontak, dan daftar menu. Tampilan mengikuti mode terang atau gelap perangkat.

## Identitas

- **Nama:** Andly Sofian Hasugian
- **NIM:** 4243250044
- **Kelas:** PSIK24C

## Fitur

- Tema Material 3 dengan warna yang dibuat dari satu seed color (`ColorScheme.fromSeed`).
- Mode terang dan gelap mengikuti pengaturan sistem.
- Bagian kepala menampilkan gambar, nama usaha, deskripsi, serta tombol **Pesan** dan **Lihat lokasi**.
- Kartu kontak berisi nomor telepon, email, alamat, dan jam buka.
- Lima menu ditampilkan dengan nama, harga Rupiah, dan kategori.
- Tombol favorit pada setiap menu mengubah ikon hati dan menampilkan `SnackBar`.
- Jika gambar usaha gagal dimuat, aplikasi menampilkan ikon restoran sebagai pengganti.

> Tombol Pesan dan Lihat lokasi saat ini hanya menampilkan pesan bahwa fiturnya akan hadir. Informasi kontak juga masih berupa data contoh.

## Tampilan

Tampilan aplikasi menggunakan latar gelap, gambar usaha dengan sudut membulat, tombol berwarna peach, kartu kontak, dan daftar menu yang dapat digulir. Warna antarmuka menyesuaikan mode sistem.

![Tampilan aplikasi Dapur Opung Medan dalam mode gelap](screenshots/aplikasi-dapur-opung-medan.png)

## Diagram Widget Tree

`(S)` = `StatelessWidget`, `(F)` = `StatefulWidget`

```text
MenuUmkmApp (S)
└─ MaterialApp [theme + darkTheme, ColorScheme.fromSeed, ThemeMode.system]
   └─ HalamanMenu (S)
      └─ Scaffold
         ├─ AppBar
         └─ SingleChildScrollView
            └─ Column
               ├─ KepalaUsaha (S)
               │  ├─ Image.network
               │  ├─ Text nama dan deskripsi
               │  └─ FilledButton + OutlinedButton
               ├─ KartuKontak (S)
               │  └─ Card > Column > ListTile kontak
               └─ KartuMenu (S) x5
                  └─ Card > ListTile
                     ├─ Text nama dan harga + Chip kategori
                     └─ TombolFavorit (F)
                        └─ IconButton
```

## Arsitektur dan Pemilihan Stateless/Stateful

Widget tree adalah susunan widget yang membentuk antarmuka. Element tree menghubungkan widget dengan posisinya dan mempertahankan state, sedangkan render tree mengatur layout dan menggambar tampilan.

Sebagian besar komponen aplikasi menggunakan `StatelessWidget` karena tampilannya ditentukan oleh konfigurasi atau parameter: `MenuUmkmApp`, `HalamanMenu`, `KepalaUsaha`, `KartuKontak`, dan `KartuMenu`. `TombolFavorit` menggunakan `StatefulWidget` karena menyimpan status favorit yang berubah saat ditekan. Setiap menu memiliki tombol favorit dan state-nya sendiri, sehingga perubahan hanya membangun ulang tombol terkait. Warna komponen diambil dari `Theme.of(context).colorScheme` agar menyesuaikan tema terang atau gelap.

## Menjalankan Aplikasi

Pastikan Flutter SDK sudah terpasang, lalu jalankan:

```bash
flutter pub get
flutter run
flutter analyze
flutter test
```

## Pengujian

Widget test di `test/widget_test.dart` memeriksa bahwa tombol favorit mengubah ikon dari hati kosong menjadi hati penuh, menampilkan pesan `SnackBar`, lalu kembali ke keadaan awal ketika ditekan lagi.
