import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/motion.dart';

class PilihanJawaban extends StatelessWidget {
  const PilihanJawaban({
    super.key,
    required this.indeks,
    required this.teks,
    required this.jawabanBenar,
    required this.pilihanTerpilih,
    required this.onTap,
  });

  /// Warna yang dipakai untuk pengujian.
  static const Color warnaNetral = Color(0x8CFFFFFF); // putih 55%
  static const Color warnaBenar = Color(0xE634C759); // hijau iOS 90%
  static const Color warnaSalah = Color(0xE6FF3B30); // merah iOS 90%

  static const Color borderNetral = Color(0x99FFFFFF);
  static const Color borderBenar = Color(0xFF34C759);
  static const Color borderSalah = Color(0xFFFF3B30);

  final int indeks;
  final String teks;
  final int jawabanBenar;

  /// `null` = belum menjawab, `-1` = waktu habis, lainnya = indeks pilihan.
  final int? pilihanTerpilih;

  final ValueChanged<int> onTap;

  bool get _sudahMenjawab => pilihanTerpilih != null;

  Color get _warna {
    if (!_sudahMenjawab) return warnaNetral;
    if (indeks == jawabanBenar) return warnaBenar;
    if (indeks == pilihanTerpilih) return warnaSalah;
    return warnaNetral;
  }

  Color get _warnaBorder {
    if (!_sudahMenjawab) return borderNetral;
    if (indeks == jawabanBenar) return borderBenar;
    if (indeks == pilihanTerpilih) return borderSalah;
    return borderNetral;
  }

  IconData? get _ikon {
    if (!_sudahMenjawab) return null;
    if (indeks == jawabanBenar) return Icons.check_circle_rounded;
    if (indeks == pilihanTerpilih) return Icons.cancel_rounded;
    return null;
  }

  Color get _warnaTeks {
    if (!_sudahMenjawab) return const Color(0xFF1C1C1E);
    if (indeks == jawabanBenar) return Colors.white;
    if (indeks == pilihanTerpilih) return Colors.white;
    return const Color(0xFF1C1C1E);
  }

  String get _abjad => String.fromCharCode(65 + indeks);

  @override
  Widget build(BuildContext context) {
    final Duration durasi = Motion.durasi(context, Motion.sedang);
    final BorderRadius br = BorderRadius.circular(22);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _sudahMenjawab ? null : () => onTap(indeks),
        child: ClipRRect(
          borderRadius: br,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: AnimatedContainer(
              duration: durasi,
              curve: Motion.kurvaPerubahan,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: _warna,
                borderRadius: br,
                border: Border.all(color: _warnaBorder, width: 1.4),
              ),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.35),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.8),
                        width: 1.2,
                      ),
                    ),
                    child: Text(
                      _abjad,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: _warnaTeks,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      teks,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: _warnaTeks,
                      ),
                    ),
                  ),
                  if (_ikon != null)
                    Icon(_ikon, color: Colors.white, size: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}