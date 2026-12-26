import 'package:flutter/material.dart';

/// Model satu butir soal kuis NusaKuis.
class Soal {
  const Soal({
    required this.id,
    required this.kategori,
    required this.pertanyaan,
    required this.pilihan,
    required this.jawabanBenar,
  });

  /// Identitas unik soal.
  final String id;

  /// Id kategori (mis. `fakultas`, `fasilitas`, `sejarah`).
  final String kategori;

  /// Teks pertanyaan.
  final String pertanyaan;

  /// Empat pilihan jawaban.
  final List<String> pilihan;

  /// Indeks jawaban benar di dalam [pilihan].
  final int jawabanBenar;

  bool jawabanBenarUntuk(int indeks) => indeks == jawabanBenar;
}

/// Kategori kuis beserta ikon yang dipakai untuk Hero.
class KategoriKuis {
  const KategoriKuis({
    required this.id,
    required this.nama,
    required this.ikon,
  });

  final String id;
  final String nama;
  final IconData ikon;
}