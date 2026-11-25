import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/penjumlahan_controller.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final PenjumlahanController controller =
      Get.put(PenjumlahanController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator Penjumlahan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              TextFormField(
                controller: controller.angka1Controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  hintText: 'Masukkan Angka Pertama',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Angka pertama wajib diisi';
                  }

                  if (double.tryParse(value.trim()) == null) {
                    return 'Masukkan angka yang valid';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: controller.angka2Controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  hintText: 'Masukkan Angka Kedua',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Angka kedua wajib diisi';
                  }

                  if (double.tryParse(value.trim()) == null) {
                    return 'Masukkan angka yang valid';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.hitungPenjumlahan,
                  child: const Text('Jumlahkan'),
                ),
              ),

              const SizedBox(height: 20),

              Obx(() {
                return Text(
                  'Jumlah Perhitungan: '
                  '${controller.jumlahPerhitungan.value}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                );
              }),

              const SizedBox(height: 12),

              Obx(() {
                final data = controller.dataPenjumlahan.value;

                return GestureDetector(
                  onTap: () {
                    Get.to(() => DetailPage());
                  },
                  child: Text(
                    data == null
                        ? 'Belum ada data'
                        : 'Hasil: ${data.hasil} (Tekan untuk detail)',
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
