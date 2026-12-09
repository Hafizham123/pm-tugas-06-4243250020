import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'data.dart';

class HalamanDetailDestinasi extends StatelessWidget {
  final int id;

  const HalamanDetailDestinasi({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final Destinasi? destinasi = cariDestinasi(id);

    // Spesifikasi 3: Penanganan jika ID tidak dikenal
    if (destinasi == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Tidak Ditemukan')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.search_off,
                  size: 64,
                  color: Theme.of(context).colorScheme.error,
                ),
                const SizedBox(height: 16),
                Text(
                  'Destinasi dengan ID #$id tidak ditemukan.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => context.go('/destinasi'),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali ke Daftar'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Spesifikasi 4: LayoutBuilder membedakan susunan vertikal (layar sempit) dan berdampingan (layar lebar)
    return Scaffold(
      appBar: AppBar(
        title: Text(
          destinasi.nama,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool layarLebar = constraints.maxWidth >= 700;

          if (layarLebar) {
            // Susunan Berdampingan (Row) untuk Tablet / Layar Lebar
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 5,
                    child: _BannerDestinasi(destinasi: destinasi, tinggi: 320),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 6,
                    child: SingleChildScrollView(
                      child: _InfoDetailDestinasi(destinasi: destinasi),
                    ),
                  ),
                ],
              ),
            );
          }

          // Susunan Vertikal (Column) untuk Ponsel / Layar Sempit
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _BannerDestinasi(destinasi: destinasi, tinggi: 220),
                const SizedBox(height: 20),
                _InfoDetailDestinasi(destinasi: destinasi),
              ],
            ),
          );
        },
      ),
    );
  }
}

// Spesifikasi 4: Minimal satu Stack (label kategori di atas banner ilustrasi)
class _BannerDestinasi extends StatelessWidget {
  final Destinasi destinasi;
  final double tinggi;

  const _BannerDestinasi({required this.destinasi, required this.tinggi});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: tinggi,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              color: destinasi.warna.withValues(alpha: 0.2),
              child: Icon(
                destinasi.ikon,
                size: 96,
                color: destinasi.warna,
              ),
            ),
            Positioned(
              bottom: 12,
              left: 12,
              child: Chip(
                avatar: Icon(Icons.label, size: 16, color: colorScheme.primary),
                label: Text(destinasi.kategori),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoDetailDestinasi extends StatelessWidget {
  final Destinasi destinasi;

  const _InfoDetailDestinasi({required this.destinasi});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          destinasi.nama,
          style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.location_city, color: colorScheme.primary),
                title: const Text('Lokasi Kabupaten / Kota'),
                subtitle: Text(destinasi.kabupatenKota),
              ),
              const Divider(height: 1),
              ListTile(
                leading: Icon(Icons.confirmation_number, color: colorScheme.primary),
                title: const Text('Harga Tiket Masuk'),
                subtitle: Text(destinasi.hargaTiket),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Deskripsi Destinasi',
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          destinasi.deskripsi,
          style: textTheme.bodyLarge?.copyWith(height: 1.5),
        ),
      ],
    );
  }
}