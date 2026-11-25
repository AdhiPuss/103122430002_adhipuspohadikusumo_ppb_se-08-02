import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/calculation_model.dart';

class CalculationController extends GetxController {
  final TextEditingController angkaPertamaController =
      TextEditingController();

  final TextEditingController angkaKeduaController =
      TextEditingController();

  final operasiTerpilih = ''.obs;

  final RxList<CalculationModel> riwayatPerhitungan =
      <CalculationModel>[].obs;

  String? hitung(String operasi) {
    if (angkaPertamaController.text.isEmpty) {
      return 'Angka pertama wajib diisi';
    }

    if (angkaKeduaController.text.isEmpty) {
      return 'Angka kedua wajib diisi';
    }

    double? angka1 =
        double.tryParse(angkaPertamaController.text);

    double? angka2 =
        double.tryParse(angkaKeduaController.text);

    if (angka1 == null || angka2 == null) {
      return 'Masukkan angka yang valid';
    }

    if (operasi == 'Pembagian' && angka2 == 0) {
      return 'Tidak dapat melakukan pembagian dengan nol';
    }

    double hasil = 0;

    switch (operasi) {
      case 'Penjumlahan':
        hasil = angka1 + angka2;
        break;

      case 'Pengurangan':
        hasil = angka1 - angka2;
        break;

      case 'Perkalian':
        hasil = angka1 * angka2;
        break;

      case 'Pembagian':
        hasil = angka1 / angka2;
        break;
    }

    final perhitungan = CalculationModel(
      angka1: angka1,
      angka2: angka2,
      operasi: operasi,
      hasil: hasil,
    );

    riwayatPerhitungan.add(perhitungan);
    operasiTerpilih.value = operasi;

    return null;
  }

  void hapusRiwayat(int index) {
    riwayatPerhitungan.removeAt(index);
  }

  void hapusSemuaRiwayat() {
    riwayatPerhitungan.clear();
  }

  @override
  void onClose() {
    angkaPertamaController.dispose();
    angkaKeduaController.dispose();
    super.onClose();
  }
}
