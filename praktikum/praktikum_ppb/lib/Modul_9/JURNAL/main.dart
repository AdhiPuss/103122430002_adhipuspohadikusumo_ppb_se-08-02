import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/calculation_controller.dart';
import 'models/calculation_model.dart';

void main() {
  Get.put(CalculationController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF7F8FC),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CalculationController>();

    final daftarOperasi = [
      {'nama': 'Penjumlahan', 'simbol': '+'},
      {'nama': 'Pengurangan', 'simbol': '-'},
      {'nama': 'Perkalian', 'simbol': '×'},
      {'nama': 'Pembagian', 'simbol': '÷'},
    ];

    String formatAngka(double angka) {
      if (angka == angka.toInt()) {
        return angka.toInt().toString();
      }
      return angka.toString();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Kalkulator',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller.angkaPertamaController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              decoration: const InputDecoration(
                hintText: 'Angka Pertama',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: controller.angkaKeduaController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              decoration: const InputDecoration(
                hintText: 'Angka Kedua',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: daftarOperasi.map((item) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Obx(() {
                      final terpilih =
                          controller.operasiTerpilih.value ==
                              item['nama'];

                      return ElevatedButton(
                        onPressed: () {
                          final error = controller.hitung(
                            item['nama']!,
                          );

                          if (error != null) {
                            Get.snackbar(
                              'Kesalahan',
                              error,
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                          } else {
                            Get.snackbar(
                              'Berhasil',
                              'Perhitungan berhasil dilakukan',
                              backgroundColor: Colors.green,
                              colorText: Colors.white,
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              terpilih ? Colors.blue : Colors.white,
                          foregroundColor:
                              terpilih ? Colors.white : Colors.blue,
                        ),
                        child: Text(
                          item['simbol']!,
                          style: const TextStyle(fontSize: 18),
                        ),
                      );
                    }),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Riwayat Perhitungan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    controller.hapusSemuaRiwayat();
                  },
                  icon: const Icon(Icons.delete),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Expanded(
              child: Obx(() {
                if (controller.riwayatPerhitungan.isEmpty) {
                  return const Center(
                    child: Text('Belum ada data'),
                  );
                }

                return ListView.builder(
                  itemCount:
                      controller.riwayatPerhitungan.length,
                  itemBuilder: (context, index) {
                    final data =
                        controller.riwayatPerhitungan[index];

                    return Card(
                      color: Colors.white,
                      margin: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                Get.to(
                                  () => DetailPage(data: data),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Text(
                                  '${formatAngka(data.angka1)} '
                                  '${data.simbol} '
                                  '${formatAngka(data.angka2)} = '
                                  '${formatAngka(data.hasil)}',
                                  style: const TextStyle(
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              controller.hapusRiwayat(index);
                            },
                            icon: const Icon(Icons.delete),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final CalculationModel data;

  const DetailPage({
    super.key,
    required this.data,
  });

  String formatAngka(double angka) {
    if (angka == angka.toInt()) {
      return angka.toInt().toString();
    }
    return angka.toString();
  }
  
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CalculationController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Perhitungan'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Detail Perhitungan',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ListTile(
              tileColor: Colors.white,
              title: const Text('Angka Pertama'),
              subtitle: Text(formatAngka(data.angka1)),
            ),

            const SizedBox(height: 8),

            ListTile(
              tileColor: Colors.white,
              title: const Text('Jenis Operasi'),
              subtitle: Text(
                '${data.operasi} (${data.simbol})',
              ),
            ),

            const SizedBox(height: 8),

            ListTile(
              tileColor: Colors.white,
              title: const Text('Angka Kedua'),
              subtitle: Text(formatAngka(data.angka2)),
            ),

            const SizedBox(height: 8),

            ListTile(
              tileColor: Colors.white,
              title: const Text('Hasil Perhitungan'),
              subtitle: Text(
                formatAngka(data.hasil),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Keterangan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                data.keterangan,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
