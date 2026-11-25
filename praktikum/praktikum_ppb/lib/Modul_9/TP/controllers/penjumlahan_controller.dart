import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/penjumlahan.dart';

class PenjumlahanController extends GetxController {
  final angka1Controller = TextEditingController();
  final angka2Controller = TextEditingController();

  final formKey = GlobalKey<FormState>();

  final Rxn<Penjumlahan> dataPenjumlahan =
      Rxn<Penjumlahan>();

  final jumlahPerhitungan = 0.obs;

  void hitungPenjumlahan() {
    if (formKey.currentState!.validate()) {
      double angka1 =
          double.parse(angka1Controller.text);

      double angka2 =
          double.parse(angka2Controller.text);

      double hasil = angka1 + angka2;

      dataPenjumlahan.value = Penjumlahan(
        angka1: angka1,
        angka2: angka2,
        hasil: hasil,
      );

      jumlahPerhitungan.value++;

      Get.snackbar(
        'Berhasil',
        'Proses penjumlahan berhasil dilakukan '
            '($angka1 + $angka2 = $hasil)',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
        colorText: Colors.black,
      );
    }
  }

  @override
  void onClose() {
    angka1Controller.dispose();
    angka2Controller.dispose();
    super.onClose();
  }
}
