import 'dart:io';

int jumlah(int a, int b) => a + b;
int kurangin(int a, int b) => a - b;
int kalikan(int a, int b) => a * b;
double bagi(int a, int b) => a / b; 
int mod(int a, int b) => a % b;    

void main() {
  while (true) {
    print('\n=== Kalkulator Sederhana ===');
    print('1. Penjumlahan');
    print('2. Pengurangan');
    print('3. Perkalian');
    print('4. Pembagian');
    print('5. Modulus');
    print('6. Keluar');
    stdout.write('Pilih menu (1-6): ');

    String? pilihan = stdin.readLineSync();

    if (pilihan == '6') {
      print('Oke, dah keluar. Makasih ya!');
      break;
    }

    if (pilihan != '1' && pilihan != '2' && pilihan != '3' && pilihan != '4' && pilihan != '5') {
      print('Eh, umak ga salah pilih ta, coba lagi.');
      continue;
    }

    stdout.write('Masukkan angka pertama: ');
    int a = int.parse(stdin.readLineSync()!);
    stdout.write('Masukkan angka kedua: ');
    int b = int.parse(stdin.readLineSync()!);

    if (pilihan == '1') {
      print('Hasilnya: ${jumlah(a, b)}'); 
    } else if (pilihan == '2') {
      print('Hasilnya: ${kurangin(a, b)}');
    } else if (pilihan == '3') {
      print('Hasilnya: ${kalikan(a, b)}');
    } else if (pilihan == '4') {
      if (b == 0) print('maaf, gak bisa dibagi 0!');
      else print('Hasilnya: ${bagi(a, b)}'); 
    } else if (pilihan == '5') {
      if (b == 0) print('sorry, gak bisa modulus 0!');
      else print('Hasilnya: ${mod(a, b)}');   
    }
  }
}
