import 'package:flutter/material.dart';

class PesanPage extends StatelessWidget {
  const PesanPage({super.key});

  final List<Map<String, dynamic>> pesanList = const [
    {
      'judul': 'Pesan 1',
      'isi': 'Selamat datang di aplikasi.',
      'waktu': '08.00 WIB',
      'warna': Colors.blue,
    },
    {
      'judul': 'Pesan 2',
      'isi': 'Jangan lupa mengerjakan tugas.',
      'waktu': '09.30 WIB',
      'warna': Colors.green,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pesan'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: pesanList.length,
        itemBuilder: (context, index) {
          final pesan = pesanList[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: CircleAvatar(
                backgroundColor: pesan['warna'] as Color,
                child: const Icon(
                  Icons.notifications,
                  color: Colors.white,
                ),
              ),
              title: Text(
                pesan['judul'] as String,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(pesan['isi'] as String),
                    const SizedBox(height: 5),
                    Text(
                      pesan['waktu'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}