import 'package:material_ui/material_ui.dart';

void main() => runApp(const MenuUmkmApp());

// ===================== Data =====================

/// Satu menu: nama, harga, dan kategori.
typedef DataMenu = ({String nama, int harga, String kategori});

const String namaUsaha = 'Dapur Opung Medan';
const String deskripsiUsaha =
    'Masakan khas Medan dengan resep keluarga sejak 1998. '
    'Dimasak segar setiap hari dengan rempah pilihan.';

// Ganti dengan foto usaha Anda. Bisa memakai Image.asset bila gambar
// disimpan di folder assets/ dan didaftarkan di pubspec.yaml.
const String urlGambarUsaha = 'https://picsum.photos/800/400';

const List<DataMenu> daftarMenu = [
  (nama: 'Soto Medan', harga: 28000, kategori: 'Makanan berkuah'),
  (nama: 'Mie Gomak', harga: 25000, kategori: 'Mie'),
  (nama: 'Lontong Medan', harga: 22000, kategori: 'Sarapan'),
  (nama: 'Bika Ambon', harga: 15000, kategori: 'Kue'),
  (nama: 'Es Teh Manis', harga: 6000, kategori: 'Minuman'),
];

/// Memformat angka menjadi Rupiah, contoh: 28000 -> Rp28.000
String rupiah(int n) {
  final s = n.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp$buf';
}

/// Menampilkan SnackBar; menutup SnackBar sebelumnya agar tidak menumpuk.
void tampilkanPesan(BuildContext context, String pesan) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(pesan)));
}

// ===================== Aplikasi (Stateless) =====================

class MenuUmkmApp extends StatelessWidget {
  const MenuUmkmApp({super.key});

  // Satu-satunya warna yang ditulis langsung; sisanya dari ColorScheme.
  static const Color _warnaDasar = Color(0xFFB23A00);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: namaUsaha,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _warnaDasar),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _warnaDasar,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.system,
      home: const HalamanMenu(),
    );
  }
}

// ===================== Halaman (Stateless) =====================

class HalamanMenu extends StatelessWidget {
  const HalamanMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text(namaUsaha)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const KepalaUsaha(),
            const SizedBox(height: 24),
            Text('Kontak', style: teks.titleMedium),
            const SizedBox(height: 8),
            const KartuKontak(),
            const SizedBox(height: 24),
            Text('Daftar Menu', style: teks.titleMedium),
            const SizedBox(height: 8),
            for (final m in daftarMenu)
              KartuMenu(nama: m.nama, harga: m.harga, kategori: m.kategori),
          ],
        ),
      ),
    );
  }
}

/// Bagian kepala: gambar, nama usaha, deskripsi, dan dua tombol aksi.
class KepalaUsaha extends StatelessWidget {
  const KepalaUsaha({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(
            urlGambarUsaha,
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
            // Cadangan bila gambar gagal dimuat (tanpa internet).
            errorBuilder: (context, error, stackTrace) => Container(
              height: 200,
              width: double.infinity,
              color: skema.primaryContainer,
              child: Icon(
                Icons.restaurant,
                size: 64,
                color: skema.onPrimaryContainer,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(namaUsaha, style: teks.headlineSmall),
        const SizedBox(height: 4),
        Text(
          deskripsiUsaha,
          style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilledButton.icon(
              onPressed: () =>
                  tampilkanPesan(context, 'Fitur pemesanan segera hadir'),
              icon: const Icon(Icons.shopping_bag_outlined),
              label: const Text('Pesan'),
            ),
            OutlinedButton.icon(
              onPressed: () =>
                  tampilkanPesan(context, 'Peta lokasi segera hadir'),
              icon: const Icon(Icons.map_outlined),
              label: const Text('Lihat lokasi'),
            ),
          ],
        ),
      ],
    );
  }
}

/// Informasi kontak: Card + ListTile.
class KartuKontak extends StatelessWidget {
  const KartuKontak({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.phone_outlined),
            title: Text('+62 812-0000-0000'),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.email_outlined),
            title: Text('halo@dapuropung.example'),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.location_on_outlined),
            title: Text('Jl. Contoh No. 1, Medan, Sumatera Utara'),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.schedule_outlined),
            title: Text('Buka setiap hari, 07.00 - 21.00'),
          ),
        ],
      ),
    );
  }
}

// ===================== Kartu menu (Stateless) =====================

/// Menampilkan satu menu. Stateless: tampilannya hanya bergantung pada
/// parameter dari luar. Tombol favorit dipisah menjadi widget Stateful.
class KartuMenu extends StatelessWidget {
  const KartuMenu({
    super.key,
    required this.nama,
    required this.harga,
    required this.kategori,
  });

  final String nama;
  final int harga;
  final String kategori;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Card(
      child: ListTile(
        title: Text(nama, style: teks.titleMedium),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(rupiah(harga)),
            const SizedBox(height: 4),
            Chip(
              label: Text(kategori),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
        trailing: TombolFavorit(namaMenu: nama),
      ),
    );
  }
}

// ===================== Tombol favorit (Stateful) =====================

/// Satu-satunya bagian yang Stateful: hanya ia yang menyimpan data berubah
/// (_favorit), sehingga setState hanya membangun ulang tombol ini.
class TombolFavorit extends StatefulWidget {
  const TombolFavorit({super.key, required this.namaMenu});

  final String namaMenu;

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _favorit = false;

  void _ubah() {
    setState(() => _favorit = !_favorit);
    tampilkanPesan(
      context,
      _favorit
          ? '${widget.namaMenu} ditambahkan ke favorit'
          : '${widget.namaMenu} dihapus dari favorit',
    );
  }

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;

    return IconButton(
      onPressed: _ubah,
      tooltip: _favorit ? 'Hapus dari favorit' : 'Tambah ke favorit',
      icon: Icon(
        _favorit ? Icons.favorite : Icons.favorite_border,
        color: _favorit ? skema.primary : null,
      ),
    );
  }
}