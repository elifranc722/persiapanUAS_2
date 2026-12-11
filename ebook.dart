import 'koleksi.dart';

class Ebook extends Koleksi {
  double ukuranFile;

  Ebook({
    required super.id,
    required super.judul,
    required super.harga,
    required this.ukuranFile,
  });

  double get getukuranFile => ukuranFile;

  set setukuranFile(double ukuranFile) {
    this.ukuranFile = ukuranFile;
  }

  @override
  void tampilkanInfo() {
    print("E-Book");
  }
}