import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nusa_kuis/main.dart';
import 'package:nusa_kuis/ui/kategori/kategori_screen.dart';

void main() {
  testWidgets('NusaKuis tampil dengan halaman kategori', (tester) async {
    await tester.pumpWidget(const NusaKuisApp());
    await tester.pumpAndSettle();

    expect(find.byType(KategoriScreen), findsOneWidget);
    expect(find.text('NusaKuis'), findsOneWidget);
    expect(find.text('Sejarah Indonesia'), findsOneWidget);
    expect(find.text('Pemrograman Mobile'), findsOneWidget);
    expect(find.text('Cara Ternak Lele'), findsOneWidget);
    expect(find.text('Fisika Kuantum'), findsOneWidget);
  });
}