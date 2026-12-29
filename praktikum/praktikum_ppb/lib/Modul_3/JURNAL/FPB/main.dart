import 'dart:io';

int cariFPB(int a, int b) {
  while (b != 0) {
    int sisa = a % b;
    a = b;
    b = sisa;
  }

  return a;
}

void main() {
  stdout.write('Bilangan 1: ');
  int bilangan1 = int.parse(stdin.readLineSync()!);

  stdout.write('Bilangan 2: ');
  int bilangan2 = int.parse(stdin.readLineSync()!);

  if (bilangan1 <= 0 || bilangan2 <= 0) {
    print('Masukkan bilangan integer positif!');
    return;
  }

  int hasil = cariFPB(bilangan1, bilangan2);

  print('FPB $bilangan1 dan $bilangan2 = $hasil');
}
