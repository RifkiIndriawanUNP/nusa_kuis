import 'package:flutter/material.dart';

import '../../domain/models/soal.dart';

/// Sumber data soal NusaKuis (statis, tanpa backend).
class SoalRepository {
  const SoalRepository();

  static const List<KategoriKuis> kategori = <KategoriKuis>[
    KategoriKuis(
      id: 'sejarah',
      nama: 'Sejarah Indonesia',
      ikon: Icons.history_edu_outlined,
    ),
    KategoriKuis(
      id: 'mobile',
      nama: 'Pemrograman Mobile',
      ikon: Icons.smartphone_outlined,
    ),
    KategoriKuis(
      id: 'lele',
      nama: 'Cara Ternak Lele',
      ikon: Icons.water_outlined,
    ),
    KategoriKuis(
      id: 'kuantum',
      nama: 'Fisika Kuantum',
      ikon: Icons.auto_awesome_outlined,
    ),
  ];

  static const List<Soal> _semuaSoal = <Soal>[
    // ---------------- Sejarah Indonesia ----------------
    Soal(
      id: 'sej-1',
      kategori: 'sejarah',
      pertanyaan:
          'Proklamasi kemerdekaan Indonesia dibacakan pada tanggal ...',
      pilihan: <String>[
        '17 Agustus 1945',
        '18 Agustus 1945',
        '1 Juni 1945',
        '28 Oktober 1928',
      ],
      jawabanBenar: 0,
    ),
    Soal(
      id: 'sej-2',
      kategori: 'sejarah',
      pertanyaan: 'Tokoh yang membacakan teks Proklamasi kemerdekaan adalah ...',
      pilihan: <String>[
        'Mohammad Hatta',
        'Soekarno',
        'Soetan Sjahrir',
        'Tan Malaka',
      ],
      jawabanBenar: 1,
    ),
    Soal(
      id: 'sej-3',
      kategori: 'sejarah',
      pertanyaan:
          'Organisasi pergerakan nasional yang berdiri pada tahun 1908 adalah ...',
      pilihan: <String>[
        'Sarekat Islam',
        'Budi Utomo',
        'Perhimpunan Indonesia',
        'Indische Partij',
      ],
      jawabanBenar: 1,
    ),

    // ---------------- Pemrograman Mobile ----------------
    Soal(
      id: 'mob-1',
      kategori: 'mobile',
      pertanyaan: 'Framework Flutter dikembangkan oleh perusahaan ...',
      pilihan: <String>['Facebook', 'Google', 'Microsoft', 'Apple'],
      jawabanBenar: 1,
    ),
    Soal(
      id: 'mob-2',
      kategori: 'mobile',
      pertanyaan: 'Bahasa pemrograman utama yang digunakan di Flutter adalah ...',
      pilihan: <String>['Kotlin', 'Swift', 'Dart', 'Java'],
      jawabanBenar: 2,
    ),
    Soal(
      id: 'mob-3',
      kategori: 'mobile',
      pertanyaan:
          'Widget yang dipakai untuk animasi implisit perubahan warna adalah ...',
      pilihan: <String>[
        'AnimatedSwitcher',
        'AnimatedContainer',
        'AnimatedOpacity',
        'AnimationController',
      ],
      jawabanBenar: 1,
    ),

    // ---------------- Cara Ternak Lele ----------------
    Soal(
      id: 'lele-1',
      kategori: 'lele',
      pertanyaan:
          'Jenis kolam yang paling umum digunakan untuk budidaya lele adalah ...',
      pilihan: <String>[
        'Kolam terpal',
        'Kolam kaca',
        'Kolam marmer',
        'Kolam keramik',
      ],
      jawabanBenar: 0,
    ),
    Soal(
      id: 'lele-2',
      kategori: 'lele',
      pertanyaan: 'Suhu air optimal untuk pertumbuhan lele adalah ...',
      pilihan: <String>['20-25°C', '28-30°C', '35-40°C', '15-18°C'],
      jawabanBenar: 1,
    ),
    Soal(
      id: 'lele-3',
      kategori: 'lele',
      pertanyaan: 'Pakan utama lele yang umum digunakan peternak adalah ...',
      pilihan: <String>['Nasi putih', 'Pelet', 'Roti tawar', 'Sayuran hijau'],
      jawabanBenar: 1,
    ),

    // ---------------- Fisika Kuantum ----------------
    Soal(
      id: 'kua-1',
      kategori: 'kuantum',
      pertanyaan:
          'Prinsip ketidakpastian dalam mekanika kuantum dirumuskan oleh ...',
      pilihan: <String>[
        'Albert Einstein',
        'Niels Bohr',
        'Werner Heisenberg',
        'Erwin Schrödinger',
      ],
      jawabanBenar: 2,
    ),
    Soal(
      id: 'kua-2',
      kategori: 'kuantum',
      pertanyaan: 'Simbol konstanta Planck adalah ...',
      pilihan: <String>['c', 'h', 'G', 'k'],
      jawabanBenar: 1,
    ),
    Soal(
      id: 'kua-3',
      kategori: 'kuantum',
      pertanyaan:
          'Fenomena partikel yang berada di dua keadaan sekaligus disebut ...',
      pilihan: <String>[
        'Superposisi',
        'Entanglement',
        'Dekohorensi',
        'Difraksi',
      ],
      jawabanBenar: 0,
    ),
  ];

  List<KategoriKuis> daftarKategori() => kategori;

  List<Soal> soalUntuk(String kategoriId) => _semuaSoal
      .where((Soal soal) => soal.kategori == kategoriId)
      .toList(growable: false);

  int jumlahSoal(String kategoriId) =>
      _semuaSoal.where((Soal soal) => soal.kategori == kategoriId).length;
}