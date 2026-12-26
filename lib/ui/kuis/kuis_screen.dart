import 'package:flutter/material.dart';

import '../../data/repositories/soal_repository.dart';
import '../../domain/models/soal.dart';
import '../core/glass.dart';
import '../core/motion.dart';
import '../hasil/hasil_screen.dart';
import 'kuis_view_model.dart';
import 'widgets/bar_waktu.dart';
import 'widgets/pilihan_jawaban.dart';

/// Halaman kuis bergaya liquid glass: header dengan ikon kategori (Hero),
/// kartu soal, empat pilihan jawaban (AnimatedContainer), chip skor
/// (AnimatedSwitcher + ValueKey(skor)), dan bar waktu 15 detik
/// (AnimationController eksplisit).
class KuisScreen extends StatefulWidget {
  const KuisScreen({super.key, required this.kategori});

  final KategoriKuis kategori;

  @override
  State<KuisScreen> createState() => _KuisScreenState();
}

class _KuisScreenState extends State<KuisScreen>
    with SingleTickerProviderStateMixin {
  late final KuisViewModel _viewModel;
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _viewModel = KuisViewModel(
      soal: const SoalRepository().soalUntuk(widget.kategori.id),
    );

    // Animasi EKSPLISIT untuk bar waktu 15 detik.
    _controller = AnimationController(
      vsync: this,
      duration: Motion.waktuSoal,
    )..addStatusListener(_saatStatusBerubah);

    _controller.forward();
  }

  void _saatStatusBerubah(AnimationStatus status) {
    if (status == AnimationStatus.completed) _waktuHabis();
  }

  void _waktuHabis() {
    if (!mounted || _viewModel.sudahMenjawab) return;
    setState(() => _viewModel.lewati());
  }

  void _pilihJawaban(int indeks) {
    if (_viewModel.sudahMenjawab) return;
    _controller.stop(); // bar berhenti saat pengguna menjawab
    setState(() => _viewModel.jawab(indeks));
  }

  void _lanjut() {
    if (!_viewModel.sudahMenjawab) return;
    final bool masihAdaSoal = _viewModel.lanjut();
    if (!masihAdaSoal) {
      _bukaHasil();
      return;
    }
    setState(() {});
    _controller.forward(from: 0);
  }

  void _bukaHasil() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => HasilScreen(
          kategori: widget.kategori,
          skor: _viewModel.skor,
          total: _viewModel.jumlahSoal,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_saatStatusBerubah);
    _controller.dispose(); // wajib
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_viewModel.jumlahSoal == 0) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: NusaBackground(
          child: SafeArea(
            child: Center(
              child: GlassContainer(
                child: Text('Belum ada soal untuk ${widget.kategori.nama}.'),
              ),
            ),
          ),
        ),
      );
    }

    final Soal soal = _viewModel.soalAktif;
    final bool sudahMenjawab = _viewModel.sudahMenjawab;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: NusaBackground(
        child: SafeArea(
          child: Column(
            children: <Widget>[
              // ===== Header kaca =====
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 16, 8),
                child: Row(
                  children: <Widget>[
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      color: const Color(0xFF007AFF),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    // Hero TUJUAN untuk ikon kategori.
                    Hero(
                      tag: 'ikon-${widget.kategori.id}',
                      child: Material(
                        color: Colors.transparent,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: <Color>[
                                Color(0xFF4FACFE),
                                Color(0xFF007AFF),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            widget.kategori.ikon,
                            size: 22,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.kategori.nama,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1C1C1E),
                        ),
                      ),
                    ),
                    _SkorChip(skor: _viewModel.skor),
                  ],
                ),
              ),

              // ===== Konten =====
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      BarWaktu(animation: _controller),
                      const SizedBox(height: 10),
                      Row(
                        children: <Widget>[
                          Text(
                            'Soal ${_viewModel.indeks + 1} dari ${_viewModel.jumlahSoal}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1C1C1E),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            sudahMenjawab ? 'Waktu berhenti' : 'Sisa 15 detik',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // ===== Kartu soal kaca =====
                      AnimatedSwitcher(
                        duration: Motion.durasi(context, Motion.sedang),
                        switchInCurve: Motion.kurvaMasuk,
                        transitionBuilder:
                            (Widget child, Animation<double> anim) {
                          return FadeTransition(
                            opacity: anim,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.05),
                                end: Offset.zero,
                              ).animate(anim),
                              child: child,
                            ),
                          );
                        },
                        child: GlassContainer(
                          key: ValueKey<String>(soal.id),
                          padding: const EdgeInsets.all(20),
                          radius: 28,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: <Widget>[
                              Text(
                                soal.pertanyaan,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                  height: 1.35,
                                  color: Color(0xFF1C1C1E),
                                ),
                              ),
                              const SizedBox(height: 18),
                              for (int i = 0; i < soal.pilihan.length; i++)
                                PilihanJawaban(
                                  indeks: i,
                                  teks: soal.pilihan[i],
                                  jawabanBenar: soal.jawabanBenar,
                                  pilihanTerpilih: _viewModel.pilihanTerpilih,
                                  onTap: _pilihJawaban,
                                ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // ===== Tombol lanjut =====
                      AnimatedSwitcher(
                        duration: Motion.durasi(context, Motion.sedang),
                        child: sudahMenjawab
                            ? SizedBox(
                                key: ValueKey<String>('lanjut-${soal.id}'),
                                height: 54,
                                child: _TombolKaca(
                                  label: _viewModel.soalTerakhir
                                      ? 'Lihat Hasil'
                                      : 'Soal Berikutnya',
                                  onTap: _lanjut,
                                ),
                              )
                            : const SizedBox(
                                key: ValueKey<String>('menunggu'),
                                height: 54,
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Chip skor dengan AnimatedSwitcher ber-`key: ValueKey(skor)`.
class _SkorChip extends StatelessWidget {
  const _SkorChip({required this.skor});

  final int skor;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      radius: 99,
      tintOpacity: 0.65,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Icon(Icons.star_rounded, size: 18, color: Color(0xFFFFB800)),
          const SizedBox(width: 6),
          AnimatedSwitcher(
            duration: Motion.durasi(context, Motion.cepat),
            transitionBuilder: (Widget child, Animation<double> anim) {
              return ScaleTransition(
                scale: anim,
                child: FadeTransition(opacity: anim, child: child),
              );
            },
            child: Text(
              '$skor',
              key: ValueKey<int>(skor), // kunci unik -> animasi jalan
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1C1C1E),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Tombol liquid glass (gradien biru iOS).
class _TombolKaca extends StatelessWidget {
  const _TombolKaca({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[Color(0xFF4FACFE), Color(0xFF007AFF)],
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
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}