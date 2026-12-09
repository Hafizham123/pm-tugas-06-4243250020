import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'data.dart';

class HalamanDaftarDestinasi extends StatelessWidget {
  const HalamanDaftarDestinasi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wisata Sumatera Utara'),
        centerTitle: false,
      ),
      // Spesifikasi 2: LayoutBuilder menentukan jumlah kolom untuk 3 ukuran layar
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double lebar = constraints.maxWidth;
          final int jumlahKolom;
          final double rasioKartu;

          if (lebar < 600) {
            // Ukuran 1: Ponsel (< 600 dp) -> 2 kolom
            jumlahKolom = 2;
            rasioKartu = 0.78;
          } else if (lebar < 1024) {
            // Ukuran 2: Tablet (600 - 1023 dp) -> 3 kolom
            jumlahKolom = 3;
            rasioKartu = 0.85;
          } else {
            // Ukuran 3: Layar Lebar (>= 1024 dp) -> 4 kolom
            jumlahKolom = 4;
            rasioKartu = 0.90;
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: daftarDestinasi.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: jumlahKolom,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: rasioKartu,
            ),
            itemBuilder: (context, index) {
              return KartuDestinasi(destinasi: daftarDestinasi[index]);
            },
          );
        },
      ),
    );
  }
}

class KartuDestinasi extends StatelessWidget {
  final Destinasi destinasi;

  const KartuDestinasi({super.key, required this.destinasi});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go('/destinasi/${destinasi.id}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Stack: Label kategori melayang di atas banner ikon destinasi
            Expanded(
              flex: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    color: destinasi.warna.withValues(alpha: 0.18),
                    child: Icon(
                      destinasi.ikon,
                      size: 48,
                      color: destinasi.warna,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.surface.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        destinasi.kategori,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Informasi teks dengan penanganan ellipsis agar tidak overflow di 360 dp
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          destinasi.nama,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 14,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 2),
                            Expanded(
                              child: Text(
                                destinasi.kabupatenKota,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Text(
                      'Tiket: ${destinasi.hargaTiket}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}