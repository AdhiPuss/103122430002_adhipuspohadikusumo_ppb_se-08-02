import 'dart:io';
import 'dart:math';

List<List<int>> buatMatriks(int A, int B) {
  final random = Random();

  return List.generate(
    A,
    (_) => List.generate(
      B,
      (_) => random.nextInt(9) + 1,
    ),
  );
}

List<List<int>> transposeMatriks(List<List<int>> matriks) {
  int baris = matriks.length;
  int kolom = matriks[0].length;

  return List.generate(
    kolom,
    (i) => List.generate(
      baris,
      (j) => matriks[j][i],
    ),
  );
}

void tampilkanMatriks(List<List<int>> matriks) {
  for (var baris in matriks) {
    print(baris.join(' '));
  }
}

void main() {
  print('Matriks A x B');

  stdout.write('A: ');
  int A = int.parse(stdin.readLineSync()!);

  stdout.write('B: ');
  int B = int.parse(stdin.readLineSync()!);

  if (A <= 0 || B <= 0) {
    print('Ukuran matriks harus lebih dari 0!');
    return;
  }

  List<List<int>> matriks = buatMatriks(A, B);

  List<List<int>> hasilTranspose = transposeMatriks(matriks);

  print('\nIsi matriks:');
  tampilkanMatriks(matriks);

  print('\nHasil transpose:');
  tampilkanMatriks(hasilTranspose);
}
