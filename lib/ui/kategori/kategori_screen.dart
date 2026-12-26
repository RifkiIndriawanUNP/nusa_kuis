import 'package:flutter/material.dart';

import '../../data/repositories/soal_repository.dart';
import '../../domain/models/soal.dart';
import '../core/glass.dart';
import '../kuis/kuis_screen.dart';

/// Halaman daftar kategori kuis (liquid glass).
class KategoriScreen extends StatelessWidget {
  const KategoriScreen({super.key});

  static const LinearGradient _gradasiJudul = LinearGradient(
    colors: <Color>[Color(0xFF007AFF), Color(0xFF8E44FF)],
  );

  @override
  Widget build(BuildContext context) {
    final List<KategoriKuis> kategori = const SoalRepository().daftarKategori();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: NusaBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
            children: <Widget>[
              ShaderMask(
                shaderCallback: (Rect bounds) =>
                    _gradasiJudul.createShader(bounds),
                child: const Text(
                  'NusaKuis',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: -1,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Geser untuk memilih topik kuis.',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 28),
              for (final KategoriKuis item in kategori)
                _KartuKategori(kategori: item),
            ],
          ),
        ),
      ),
    );
  }
}

class _KartuKategori extends StatelessWidget {
  const _KartuKategori({required this.kategori});

  final KategoriKuis kategori;

  @override
  Widget build(BuildContext context) {
    final int jumlah = const SoalRepository().jumlahSoal(kategori.id);

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => KuisScreen(kategori: kategori),
            ),
          );
        },
        child: GlassContainer(
          padding: const EdgeInsets.all(16),
          radius: 26,
          boxShadow: const <BoxShadow>[
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 24,
              offset: Offset(0, 10),
            ),
          ],
          child: Row(
            children: <Widget>[
              // Ikon kategori dibungkus Hero -> diterbangkan ke KuisScreen.
              Hero(
                tag: 'ikon-${kategori.id}',
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: <Color>[Color(0xFF4FACFE), Color(0xFF007AFF)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const <BoxShadow>[
                      BoxShadow(
                        color: Color(0x33007AFF),
                        blurRadius: 14,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Icon(kategori.ikon, size: 30, color: Colors.white),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      kategori.nama,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1C1C1E),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$jumlah soal',
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0x88007AFF),
                size: 26,
              ),
            ],
          ),
        ),
      ),
    );
  }
}