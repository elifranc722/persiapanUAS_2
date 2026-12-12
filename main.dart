import 'dart:io';
import 'Ebook.dart';
import 'BukuFisik.dart';
import 'koleksi.dart';

void main(){
    bool jalan = true;
    List<Koleksi> daftarkoleksi = [];
    var nomor = 1;

    pilihmenu(){
        print('===== PERPUSTAKAAN =====');
        print('1. Tambah Koleksi');
        print('2. Lihat Koleksi');
        print('3. Hapus Koleksi');
        print('4. Keluar');
    }

    tambahkoleksi(){
        print('===== TAMBAH KOLEKSI =====');
        print('1. Buku Fisik');
        print('2. Ebook');
        stdout.write('Pilih Jenis: ');
            var jenisbuku = int.parse(stdin.readLineSync()!);
        if(jenisbuku == 1){
            stdout.write('Masukkan judul buku: ');
                var judul_buku = stdin.readLineSync()!;
            stdout.write('Masukkan harga buku: ');
                var harga_buku = double.parse(stdin.readLineSync()!);
            stdout.write('Masukkan Penerbit buku: ');
                var penerbit_buku = stdin.readLineSync()!;
            stdout.write('Apakah buku memiliki diskon? (ya/tidak): ');
                var verifdiskon = stdin.readLineSync()!;
            
            var diskon_buku = 0;
            if(verifdiskon.toLowerCase() == 'ya'){
                stdout.write('Masukkan presentase diskon (tanpa %): ');
                    diskon_buku = int.parse(stdin.readLineSync()!);
            }

            var bukubaru = BukuFisik(
                id: nomor,
                judul: judul_buku,
                harga: harga_buku,
                penerbit: penerbit_buku,
            );
            if(diskon_buku > 0){
                bukubaru.setHargaDiskon = bukubaru.hargaDiskon(diskon_buku, harga_buku);
            }
            
            daftarkoleksi.add(bukubaru);
        } else if (jenisbuku == 2){
            stdout.write('Masukkan judul E-Book: ');
                var judul_buku = stdin.readLineSync()!;
            stdout.write('Masukkan harga E-Book: ');
                var harga_buku = double.parse(stdin.readLineSync()!);
            stdout.write('Masukkan ukuran file (MB): ');
                var ukuran_buku = double.parse(stdin.readLineSync()!);
            
            var bukubaru = Ebook(
                id: nomor,
                judul: judul_buku,
                harga: harga_buku,
                ukuranFile: ukuran_buku,
            );

            daftarkoleksi.add(bukubaru);
        }
        print('Buku berhasil ditambahkan!');
        nomor++;
    }

    lihatkoleksi(){
        print('===== DAFTAR KOLEKSI =====');
        if(daftarkoleksi.isEmpty){
            print('!!!KOLEKSI MASIH KOSONG!!!');
        } else {
            nomor = 1;
            for(var element in daftarkoleksi){
                if(element is BukuFisik){
                    print('${nomor}. ID: ${element.getid}');
                    print('\tJudul Buku: ${element.getjudul}');
                    print('\tHarga: ${element.getharga}');
                    print('\tPenerbit: ${element.getpenerbit}');
                    print('\tHarga Diskon: ${element.getHargaDiskon > 0 ? element.getHargaDiskon : 'Tidak ada Diskon!'}');
                } else if(element is Ebook){
                    print('${nomor}. ID: ${element.getid}');
                    print('\tJudul Buku: ${element.getjudul}');
                    print('\tHarga: ${element.getharga}');
                    print('\tUkuran File: ${element.getukuranFile}');
                }
                nomor++;
            }
        }
    }

    hapuskoleksi(){
        lihatkoleksi();
        if(daftarkoleksi.length > 0){
            stdout.write('Silahkan masukkan ID buku yang ingin dihapus (1/2/3...)');
                var pilihan_hapus = int.parse(stdin.readLineSync()!);
            
            var posisi = -1;
            var bukuterpilih;
            
            for(var i = 0; i < daftarkoleksi.length; i++){
                if(daftarkoleksi[i].getid == pilihan_hapus){
                    posisi = i;
                    bukuterpilih = daftarkoleksi[i];
                }
            }

            if(posisi == -1){
                print('Koleksi tidak ditemukan!');
            } else {
                stdout.write('Apakah anda yakin ingin menghapus buku ${bukuterpilih.getjudul}? (ya/tidak):');
                    var verifhapus = stdin.readLineSync()!;
                if(verifhapus.toLowerCase() == 'ya'){
                    daftarkoleksi.removeAt(posisi);
                    print('Buku telah dihapus!');
                } else {
                    print('Penghapusan dibatalkan!');
                }
            }
        }
    }
    while(jalan == true){
        pilihmenu();
        stdout.write('Pilih Menu (1/2/3/4): ');
            var pilihan_menu = int.parse(stdin.readLineSync()!);
        switch(pilihan_menu){
            case 1:
            tambahkoleksi();
            break;
            case 2:
            lihatkoleksi();
            break;
            case 3:
            hapuskoleksi();
            break;
            case 4:
            exit(0);
        }
    }
}
