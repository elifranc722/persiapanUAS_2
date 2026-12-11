import 'koleksi.dart';
import 'diskon.dart';

class BukuFisik extends Koleksi with Diskon {
  String penerbit;

  BukuFisik({
    required super.id,
    required super.judul,
    required super.harga,
    required this.penerbit,
  });

  String get getpenerbit => penerbit;

  set setpenerbit(String penerbit) {
    this.penerbit = penerbit;
  }

  @override
  void tampilkanInfo() {
    print("Buku Fisik");
  }
}