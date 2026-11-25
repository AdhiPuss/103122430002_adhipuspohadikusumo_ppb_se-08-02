class CalculationModel {
  final double angka1;
  final double angka2;
  final String operasi;
  final double hasil;

  CalculationModel({
    required this.angka1,
    required this.angka2,
    required this.operasi,
    required this.hasil,
  });

  String get simbol {
    switch (operasi) {
      case 'Penjumlahan':
        return '+';
      case 'Pengurangan':
        return '-';
      case 'Perkalian':
        return '×';
      case 'Pembagian':
        return '÷';
      default:
        return '';
    }
  }

  String get keterangan {
    switch (operasi) {
      case 'Penjumlahan':
        return 'Hasil penjumlahan antara ${format(angka1)} dan ${format(angka2)} adalah ${format(hasil)}';
      case 'Pengurangan':
        return 'Hasil pengurangan antara ${format(angka1)} dan ${format(angka2)} adalah ${format(hasil)}';
      case 'Perkalian':
        return 'Hasil perkalian antara ${format(angka1)} dan ${format(angka2)} adalah ${format(hasil)}';
      case 'Pembagian':
        return 'Hasil pembagian antara ${format(angka1)} dan ${format(angka2)} adalah ${format(hasil)}';
      default:
        return '';
    }
  }

  String format(double angka) {
    if (angka == angka.toInt()) {
      return angka.toInt().toString();
    }
    return angka.toString();
  }
}
