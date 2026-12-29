import 'dart:io';

// Fungsi untuk mencari FPB
int cariFPB(int a, int b) {
  while (b != 0) {
    int sisa = a % b;
    a = b;
    b = sisa;
  }

  return a;
}

// Fungsi untuk mencari KPK
int cariKPK(int a, int b) {
  return (a * b) ~/ cariFPB(a, b);
}

void main() {
  // Input dua bilangan
  stdout.write('Bilangan 1: ');
  int bilangan1 = int.parse(stdin.readLineSync()!);

  stdout.write('Bilangan 2: ');
  int bilangan2 = int.parse(stdin.readLineSync()!);

  // Memeriksa bilangan positif
  if (bilangan1 <= 0 || bilangan2 <= 0) {
    print('Masukkan bilangan integer positif!');
    return;
  }

  // Menghitung KPK
  int hasil = cariKPK(bilangan1, bilangan2);

  // Menampilkan hasil
  print('KPK $bilangan1 dan $bilangan2 = $hasil');
}
