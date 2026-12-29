import 'package:flutter/material.dart';

final List<Map<String, String>> riwayatTes = [
  {
    'tanggal': '02/03/2022',
    'nilai': '150',
  },
  {
    'tanggal': '01/02/2022',
    'nilai': '140',
  },
  {
    'tanggal': '12/01/2022',
    'nilai': '170',
  },
  {
    'tanggal': '11/12/2021',
    'nilai': '110',
  },
  {
    'tanggal': '10/11/2021',
    'nilai': '180',
  },
  {
    'tanggal': '09/10/2021',
    'nilai': '130',
  },
  {
    'tanggal': '02/03/2021',
    'nilai': '150',
  },
  {
    'tanggal': '01/02/2021',
    'nilai': '140',
  },
  {
    'tanggal': '12/01/2021',
    'nilai': '170',
  },
  {
    'tanggal': '11/12/2020',
    'nilai': '110',
  },
  {
    'tanggal': '10/11/2020',
    'nilai': '180',
  },
  {
    'tanggal': '09/10/2020',
    'nilai': '130',
  },
  {
    'tanggal': '02/03/2020',
    'nilai': '150',
  },
  {
    'tanggal': '01/02/2020',
    'nilai': '160',
  },
  {
    'tanggal': '12/01/2020',
    'nilai': '165',
  },
  {
    'tanggal': '11/12/2019',
    'nilai': '170',
  },
  {
    'tanggal': '10/11/2019',
    'nilai': '160',
  },
  {
    'tanggal': '09/10/2019',
    'nilai': '160',
  },
];


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FF),
      body: SafeArea(
        child: Column(
          children: [
            // Header aplikasi
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CircleAvatar(
                    radius: 22,
                    backgroundColor: Color(0xFF2196F3),
                  ),

                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Welcome,',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF673AB7),
                        ),
                      ),
                      Text(
                        '103122430002 - Adhi',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Status TOEFL
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF2196F3),
                    Color(0xFF9C27B0),
                    Color(0xFFE040FB),
                  ],
                ),
              ),
              child: const Column(
                children: [
                  Text(
                    'Status tes TOEFL Anda:',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    'LULUS',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Text(
                            'Listening',
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(
                            '80',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),

                      Column(
                        children: [
                          Text(
                            'Structure',
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(
                            '80',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),

                      Column(
                        children: [
                          Text(
                            'Reading',
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(
                            '90',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Judul Riwayat Tes
            const Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  'Riwayat Tes',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
            // Menampilkan daftar riwayat tes
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12),

                // Jumlah data yang ditampilkan
                itemCount: riwayatTes.length,

                // Mengaktifkan scroll pada daftar
                physics: const AlwaysScrollableScrollPhysics(),

                // Membuat setiap item secara dinamis
                itemBuilder: (context, index) {
                  final data = riwayatTes[index];

                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Color(0xFFDDDDDD),
                          width: 0.8,
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Tanggal tes:',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF64A5D8),
                              ),
                            ),
                            Text(
                              data['tanggal']!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF64A5D8),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 4),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Nilai: ${data['nilai']}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF64A5D8),
                              ),
                            ),
                            Text(
                              data['nilai']!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF64A5D8),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
