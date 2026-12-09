import 'package:flutter/material.dart';

// Spesifikasi 1: Model Destinasi dengan minimal 6 data
class Destinasi {
  final int id;
  final String nama;
  final String kabupatenKota;
  final String kategori;
  final String deskripsi;
  final String hargaTiket;
  final IconData ikon;
  final Color warna;

  const Destinasi({
    required this.id,
    required this.nama,
    required this.kabupatenKota,
    required this.kategori,
    required this.deskripsi,
    required this.hargaTiket,
    required this.ikon,
    required this.warna,
  });
}

const List<Destinasi> daftarDestinasi = [
  Destinasi(
    id: 1,
    nama: 'Danau Toba & Pulau Samosir',
    kabupatenKota: 'Kabupaten Samosir',
    kategori: 'Wisata Alam',
    deskripsi:
        'Danau vulkanik terbesar di Asia Tenggara dengan panorama perbukitan hijau serta kekayaan budaya Batak Toba di Pulau Samosir.',
    hargaTiket: 'Rp15.000',
    ikon: Icons.water,
    warna: Color(0xFF006A6A),
  ),
  Destinasi(
    id: 2,
    nama: 'Bukit Lawang',
    kabupatenKota: 'Kabupaten Langkat',
    kategori: 'Ekowisata',
    deskripsi:
        'Kawasan konservasi orangutan Sumatera di tepi Taman Nasional Gunung Leuser dengan aliran sungai jernih dan jalur trekking hutan hujan.',
    hargaTiket: 'Rp20.000',
    ikon: Icons.forest,
    warna: Color(0xFF2E7D32),
  ),
  Destinasi(
    id: 3,
    nama: 'Istana Maimun',
    kabupatenKota: 'Kota Medan',
    kategori: 'Sejarah',
    deskripsi:
        'Ikon sejarah Kesultanan Deli yang memadukan arsitektur Melayu, Islam, Spanyol, dan Italia dengan dominasi warna kuning keemasan.',
    hargaTiket: 'Rp10.000',
    ikon: Icons.account_balance,
    warna: Color(0xFFF9A825),
  ),
  Destinasi(
    id: 4,
    nama: 'Air Terjun Sipiso-piso',
    kabupatenKota: 'Kabupaten Karo',
    kategori: 'Wisata Alam',
    deskripsi:
        'Air terjun setinggi 120 meter yang mengalir dari sungai bawah tanah di tepi kaldera utara Danau Toba dengan udara pegunungan yang sejuk.',
    hargaTiket: 'Rp10.000',
    ikon: Icons.landscape,
    warna: Color(0xFF0277BD),
  ),
  Destinasi(
    id: 5,
    nama: 'Pantai Pandan',
    kabupatenKota: 'Kabupaten Tapanuli Tengah',
    kategori: 'Bahari',
    deskripsi:
        'Pantai berpasir putih dengan ombak tenang dan pemandangan pulau-pulau kecil di Teluk Tapian Nauli yang cocok untuk wisata keluarga.',
    hargaTiket: 'Rp5.000',
    ikon: Icons.beach_access,
    warna: Color(0xFFEF6C00),
  ),
  Destinasi(
    id: 6,
    nama: 'Taman Alam Lumbini',
    kabupatenKota: 'Kabupaten Karo',
    kategori: 'Religi & Taman',
    deskripsi:
        'Replika Pagoda Shwedagon berlapis cat emas yang megah di Berastagi, dikelilingi taman bunga yang asri dan udara sejuk dataran tinggi.',
    hargaTiket: 'Gratis',
    ikon: Icons.temple_buddhist,
    warna: Color(0xFFC62828),
  ),
];

Destinasi? cariDestinasi(int id) {
  for (final d in daftarDestinasi) {
    if (d.id == id) return d;
  }
  return null;
}