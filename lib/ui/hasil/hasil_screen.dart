import 'package:flutter/material.dart';

import '../../domain/models/soal.dart';
import '../core/glass.dart';
import '../core/motion.dart';
import '../kuis/kuis_screen.dart';

/// Halaman hasil bergaya liquid glass.
class HasilScreen extends StatelessWidget {
  const HasilScreen({
    super.key,
    required this.kategori,
    required this.skor,
    required this.total,
  });

  final KategoriKuis kategori;
  final int skor;
  final int total;

  double get _rasio => total == 0 ? 0 : skor / total;

  String get _pesan {
    if (_rasio >= 0.8) {
      return 'Luar biasa! Kamu sangat menguasai topik ini.';
    }
    if (_rasio >= 0.5) {
      return 'Bagus! Sedikit lagi kamu menguasainya.';
    }
    return 'Ayo pelajari lagi, kamu pasti bisa lebih baik!';
  }

  void _ulangi(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => KuisScreen(kategori: kategori),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: NusaBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: GlassContainer(
                padding: const EdgeInsets.all(28),
                radius: 32,
                tintOpacity: 0.6,
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x1A000000),
                    blurRadius: 30,
                    offset: Offset(0, 14),
                  ),
                ],
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Hero(
                      tag: 'ikon-${kategori.id}',
                      child: Material(
                        color: Colors.transparent,
                        child: Container(
                          width: 96,
                          height: 96,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: <Color>[
                                Color(0xFF4FACFE),
                                Color(0xFF007AFF),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: const <BoxShadow>[
                              BoxShadow(
                                color: Color(0x40007AFF),
                                blurRadius: 20,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Icon(
                            kategori.ikon,
                            size: 48,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Kuis ${kategori.nama}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF8E8E93),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Selesai!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF1C1C1E),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Skor akhir menghitung naik dari 0.
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0, end: skor.toDouble()),
                      duration: Motion.durasi(context, Motion.lambat),
                      curve: Motion.kurvaMasuk,
                      builder:
                          (BuildContext context, double nilai, Widget? _) {
                        return Text(
                          '${nilai.round()}',
                          key: const ValueKey<String>('skor-akhir'),
                          style: const TextStyle(
                            fontSize: 84,
                            height: 1.0,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF007AFF),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'dari $total soal',
                      style: const TextStyle(
                        color: Color(0xFF8E8E93),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      _pesan,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.4,
                        color: Color(0xFF1C1C1E),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => _ulangi(context),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: <Color>[
                                Color(0xFF4FACFE),
                                Color(0xFF007AFF),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: const <BoxShadow>[
                              BoxShadow(
                                color: Color(0x40007AFF),
                                blurRadius: 18,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          child: const Text(
                            'Ulangi Kuis',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: TextButton.styleFrom(
                          foregroundColor: const Color(0xFF007AFF),
                        ),
                        child: const Text(
                          'Kembali ke Kategori',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}