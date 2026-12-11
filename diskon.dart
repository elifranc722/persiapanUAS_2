mixin Diskon {
  double _hargaDiskon = 0;

  double hargaDiskon(int persen, double harga) {
    return harga - (harga * persen / 100);
  }

  double get getHargaDiskon => _hargaDiskon;

  set setHargaDiskon(double harga) {
    _hargaDiskon = harga;
  }
}