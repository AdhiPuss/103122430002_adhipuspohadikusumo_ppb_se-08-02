abstract class BisaDiservis {
  void servis();
}

class Kendaraan {
  String name;
  int kecepatan;

  Kendaraan(this.name, this.kecepatan);

  void bergerak() {
    print('$name bergerak dengan kecepatan $kecepatan km/jam');
  }
}

mixin GPS {
  void tampilkanLokasi() {
    print('Lokasi: Indonesia');
  }
}

class Mobil extends Kendaraan with GPS implements BisaDiservis {
  String nomorPolisi;
  String? namaPemilik;

  Mobil(
    String name,
    int kecepatan,
    this.nomorPolisi, {
    this.namaPemilik,
  }) : super(name, kecepatan);

  void tampilkanInformasi() {
    print('Nama: $name');
    print('Nomor Polisi: $nomorPolisi');
    print('Pemilik: ${namaPemilik ?? 'Belum ada'}');
  }

  @override
  void servis() {
    print('$name sedang diservis');
  }
}

extension KecepatanExtension on int {
  String kmPerJam() {
    return '$this km/jam';
  }
}

void tampilkanMobil(String nama, int kecepatan) {
  print('$nama memiliki kecepatan ${kecepatan.kmPerJam()}');
}

void main() {
  Mobil mobil = Mobil(
    'Toyota Avanza',
    80,
    'R 1234 AB',
    namaPemilik: 'Adhi',
  );
  mobil.tampilkanInformasi();
  mobil.bergerak();
  mobil.servis();
  mobil.tampilkanLokasi();
  tampilkanMobil('Honda Civic', 100);
}