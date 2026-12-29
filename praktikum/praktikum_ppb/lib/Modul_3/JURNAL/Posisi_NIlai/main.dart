import 'dart:io';

void main() {
  // Membuat List 2 dimensi sesuai ketentuan
  List<List<int>> data = [
    [5, 10, 15],
    [2, 4, 6, 8],
    [1, 4, 9, 16, 25],
    [3, 4, 5, 6, 7, 8],
  ];

  // Menampilkan isi List
  print('Isi List:');
  for (var baris in data) {
    print(baris.join(' '));
  }

  // Memasukkan angka yang ingin dicari
  stdout.write('\nBilangan yang dicari: ');
  int nilai = int.parse(stdin.readLineSync()!);

  // Memanggil fungsi pencarian
  cariPosisi(data, nilai);
}

// Fungsi untuk mencari posisi nilai dalam List
void cariPosisi(List<List<int>> data, int nilai) {
  bool ditemukan = false;

  // Melakukan pencarian pada setiap baris dan kolom
  for (int i = 0; i < data.length; i++) {
    for (int j = 0; j < data[i].length; j++) {
      if (data[i][j] == nilai) {
        if (!ditemukan) {
          print('\n$nilai berada di:');
        }

        // Menampilkan posisi menggunakan indeks mulai dari 1
        print('baris ${i + 1} kolom ${j + 1}');
        ditemukan = true;
      }
    }
  }

  // Jika nilai tidak ditemukan
  if (!ditemukan) {
    print('$nilai tidak ditemukan di dalam List.');
  }
}
