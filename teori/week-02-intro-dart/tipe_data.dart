void main() {
    // String, Integer, Boolean, Double, List, Map, Float, Dynamic, Var, Final, Const
    // Tipe Primitif: int, double, bool, Float
    // Tipe Non-Primitif: List, Map, String

    String nama = "Arif Stand Pramudya";
    int umur = 20;
    double tinggi = 175;
    bool isStudent = true;

    print ("Nama adalah $nama, dan umur saya adalah $umur tahun, tinggi saya adalah $tinggi cm, dan status saya adalah ${isStudent ? "Mahasiswa" : "Bukan Mahasiswa"}");

    var a = "Nilai saya adalah A"; // Mode compile
    print(a);
    print("Tipe data dari a adalah ${a.runtimeType}");
    a = "Nilai saya adalah B";
    print(a);
    // Jadi pada saaat program sudah di compile, maka tipe data dari a sudah ditentukan, sehingga tidak bisa diubah menjadi tipe data lain.
    // Contoh adalah kita mengganti nilai dari a menjadi tipe data integer, maka akan terjadi error.

    dynamic b = "Nilai saya adalah A"; // Mode runtime
    print(b);
    print("Tipe data dari b adalah ${b.runtimeType}");
    b = 10;
    print(b);
    print("Tipe data dari b adalah ${b.runtimeType}");

    var namaLengkap;

    //collecttion => list => array
    //list secara index dimulai dari 0, 1, 2, ... a
    List<String> names = ["Agus Handoko", "Budi Sudjataiko", "Cacing Sutra"];
    print(names);
    names.add("Joko Anwar");
    print(n0ames[3]);
    print(names.length);

    List<dynamic> numbers = ["12", 1, -10, 20.5, 40.5];
    print(numbers);

    // ollection => map => key n value
}