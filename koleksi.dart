abstract class Koleksi {
  int id;
  String judul;
  double harga;

  Koleksi({
    required this.id,
    required this.judul,
    required this.harga,
  });

  int get getid => id;
  String get getjudul => judul;
  double get getharga => harga;

  set setid(int id) => this.id = id;
  set setjudul(String judul) => this.judul = judul;
  set setharga(double harga) => this.harga = harga;

  void tampilkanInfo();
}