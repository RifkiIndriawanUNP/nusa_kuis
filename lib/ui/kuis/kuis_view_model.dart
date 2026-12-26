import '../../domain/models/soal.dart';

/// State & logika kuis (tanpa widget), mudah diuji.
class KuisViewModel {
  KuisViewModel({required List<Soal> soal})
      : assert(soal.isNotEmpty, 'Daftar soal tidak boleh kosong'),
        _soal = List<Soal>.unmodifiable(soal);

  final List<Soal> _soal;

  int _indeks = 0;
  int _skor = 0;
  int? _pilihanTerpilih;
  bool _selesai = false;

  int get indeks => _indeks;
  int get skor => _skor;
  int get jumlahSoal => _soal.length;
  bool get selesai => _selesai;

  /// `null` = belum menjawab, `-1` = waktu habis, `>= 0` = indeks pilihan.
  int? get pilihanTerpilih => _pilihanTerpilih;

  bool get sudahMenjawab => _pilihanTerpilih != null;
  bool get soalTerakhir => _indeks == _soal.length - 1;
  Soal get soalAktif => _soal[_indeks];

  /// Mencatat jawaban pengguna. Mengembalikan `true` bila benar.
  bool jawab(int pilihan) {
    if (sudahMenjawab) return false;
    _pilihanTerpilih = pilihan;
    final bool benar = soalAktif.jawabanBenarUntuk(pilihan);
    if (benar) _skor += 1;
    return benar;
  }

  /// Dipanggil ketika bar waktu 15 detik habis tanpa jawaban.
  void lewati() {
    if (sudahMenjawab) return;
    _pilihanTerpilih = -1;
  }

  /// Mengembalikan `true` bila masih ada soal berikutnya.
  bool lanjut() {
    if (!sudahMenjawab) return false;
    if (soalTerakhir) {
      _selesai = true;
      return false;
    }
    _indeks += 1;
    _pilihanTerpilih = null;
    return true;
  }
}