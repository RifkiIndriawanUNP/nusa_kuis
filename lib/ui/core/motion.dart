import 'package:flutter/material.dart';

/// Satu-satunya tempat penyimpanan durasi & kurva animasi NusaKuis.
///
/// Semua pemakaian durasi wajib lewat [Motion.durasi] supaya animasi
/// otomatis menjadi nol ketika pengguna menonaktifkan animasi
/// (`MediaQuery.disableAnimationsOf(context) == true`).
class Motion {
  const Motion._();

  /// Perubahan kecil: warna pilihan, skala tombol.
  static const Duration cepat = Duration(milliseconds: 180);

  /// Pergantian konten: AnimatedContainer, AnimatedSwitcher.
  static const Duration sedang = Duration(milliseconds: 320);

  /// Penekanan: hitungan skor akhir (TweenAnimationBuilder).
  static const Duration lambat = Duration(milliseconds: 900);

  /// Batas waktu menjawab satu soal.
  ///
  /// Catatan: ini adalah durasi *fungsional* (batas waktu kuis), bukan
  /// animasi dekoratif, sehingga tidak dinolkan saat animasi dimatikan —
  /// kalau dinolkan, soal akan langsung hangus.
  static const Duration waktuSoal = Duration(seconds: 15);

  static const Curve kurvaMasuk = Curves.easeOutCubic;
  static const Curve kurvaPerubahan = Curves.easeInOutCubic;

  /// Mengembalikan [durasi] aslinya, atau [Duration.zero] bila animasi
  /// dinonaktifkan oleh sistem/aplikasi.
  static Duration durasi(BuildContext context, Duration durasi) {
    return MediaQuery.disableAnimationsOf(context) ? Duration.zero : durasi;
  }
}