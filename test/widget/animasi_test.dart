import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nusa_kuis/data/repositories/soal_repository.dart';
import 'package:nusa_kuis/domain/models/soal.dart';
import 'package:nusa_kuis/ui/core/motion.dart';
import 'package:nusa_kuis/ui/hasil/hasil_screen.dart';
import 'package:nusa_kuis/ui/kategori/kategori_screen.dart';
import 'package:nusa_kuis/ui/kuis/kuis_screen.dart';
import 'package:nusa_kuis/ui/kuis/widgets/bar_waktu.dart';
import 'package:nusa_kuis/ui/kuis/widgets/pilihan_jawaban.dart';

void main() {
  const KategoriKuis kategoriSejarah = KategoriKuis(
    id: 'sejarah',
    nama: 'Sejarah Indonesia',
    ikon: Icons.history_edu_outlined,
  );

  Future<void> tapPilihan(WidgetTester tester, int indeks) async {
    final Finder target = find.byType(PilihanJawaban).at(indeks);
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  group('Motion', () {
    testWidgets('memakai durasi normal saat animasi aktif', (tester) async {
      Duration? hasil;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (BuildContext context) {
              hasil = Motion.durasi(context, Motion.sedang);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(hasil, Motion.sedang);
    });

    testWidgets('durasi menjadi nol saat disableAnimations = true',
        (tester) async {
      Duration? hasil;
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: Builder(
              builder: (BuildContext context) {
                hasil = Motion.durasi(context, Motion.sedang);
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );
      expect(hasil, Duration.zero);
    });
  });

  group('KategoriScreen', () {
    testWidgets('menampilkan semua kategori baru dengan Hero', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: KategoriScreen()));

      expect(find.byType(Hero), findsNWidgets(SoalRepository.kategori.length));
      expect(find.text('Sejarah Indonesia'), findsOneWidget);
      expect(find.text('Pemrograman Mobile'), findsOneWidget);
      expect(find.text('Cara Ternak Lele'), findsOneWidget);
      expect(find.text('Fisika Kuantum'), findsOneWidget);
    });
  });

  group('KuisScreen', () {
    testWidgets('jawaban benar: AnimatedContainer hijau & skor naik',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: KuisScreen(kategori: kategoriSejarah)),
      );
      await tester.pump();

      expect(find.byType(BarWaktu), findsOneWidget);
      expect(find.byType(PilihanJawaban), findsNWidgets(4));

      final Soal soal = const SoalRepository().soalUntuk('sejarah').first;
      // Soal pertama: jawabanBenar == 0 (17 Agustus 1945).

      final BoxDecoration awal = tester
          .widget<AnimatedContainer>(find.descendant(
            of: find.byType(PilihanJawaban).at(soal.jawabanBenar),
            matching: find.byType(AnimatedContainer),
          ))
          .decoration! as BoxDecoration;
      expect(awal.color, PilihanJawaban.warnaNetral);

      await tapPilihan(tester, soal.jawabanBenar);

      final BoxDecoration akhir = tester
          .widget<AnimatedContainer>(find.descendant(
            of: find.byType(PilihanJawaban).at(soal.jawabanBenar),
            matching: find.byType(AnimatedContainer),
          ))
          .decoration! as BoxDecoration;
      expect(akhir.color, PilihanJawaban.warnaBenar);

      // Skor berganti lewat AnimatedSwitcher ber-key ValueKey(skor).
      expect(find.byKey(const ValueKey<int>(1)), findsOneWidget);
      expect(find.text('Soal Berikutnya'), findsOneWidget);
    });

    testWidgets('jawaban salah: pilihan berubah merah', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: KuisScreen(kategori: kategoriSejarah)),
      );
      await tester.pump();

      final Soal soal = const SoalRepository().soalUntuk('sejarah').first;
      final int salah = (soal.jawabanBenar + 1) % 4;

      await tapPilihan(tester, salah);

      final BoxDecoration dekorasi = tester
          .widget<AnimatedContainer>(find.descendant(
            of: find.byType(PilihanJawaban).at(salah),
            matching: find.byType(AnimatedContainer),
          ))
          .decoration! as BoxDecoration;
      expect(dekorasi.color, PilihanJawaban.warnaSalah);
      expect(find.byKey(const ValueKey<int>(0)), findsOneWidget);
    });

    testWidgets('waktu habis menghentikan bar dan membuka tombol lanjut',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: KuisScreen(kategori: kategoriSejarah)),
      );
      await tester.pump();
      expect(find.text('Soal Berikutnya'), findsNothing);

      await tester.pump(const Duration(seconds: 16));
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Soal Berikutnya'), findsOneWidget);
      expect(find.text('Soal 1 dari 3'), findsOneWidget);
    });
  });

  group('HasilScreen', () {
    testWidgets('skor menghitung naik dari 0 dengan TweenAnimationBuilder',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: HasilScreen(kategori: kategoriSejarah, skor: 3, total: 3),
        ),
      );

      // Frame awal: masih 0.
      expect(find.byKey(const ValueKey<String>('skor-akhir')), findsOneWidget);
      expect(find.text('0'), findsOneWidget);

      // Di tengah animasi belum mencapai 3.
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('3'), findsNothing);

      // Setelah animasi selesai: 3.
      await tester.pump(const Duration(milliseconds: 700));
      expect(find.text('3'), findsOneWidget);
      expect(find.text('Ulangi Kuis'), findsOneWidget);
    });
  });
}