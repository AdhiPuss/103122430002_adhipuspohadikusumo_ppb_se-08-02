import 'package:flutter/material.dart';

class BiodataPage extends StatelessWidget {
  const BiodataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F8FF),
      appBar: AppBar(
        title: const Text(
          'Biodata',
          style: TextStyle(
            fontSize: 14,
            color: Colors.blue,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF0F8FF),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            biodataItem(
              icon: Icons.person_outline,
              label: 'Nama Lengkap',
              value: 'Adhi',
            ),
            const SizedBox(height: 10),

            biodataItem(
              icon: Icons.badge_outlined,
              label: 'NIM',
              value: '103122430002',
            ),
            const SizedBox(height: 10),

            biodataItem(
              icon: Icons.school_outlined,
              label: 'Jurusan',
              value: 'Software Engineering',
            ),
            const SizedBox(height: 10),

            biodataItem(
              icon: Icons.cake_outlined,
              label: 'Umur',
              value: '20',
            ),
          ],
        ),
      ),
      bottomNavigationBar: const SizedBox(height: 0),
    );
  }

  Widget biodataItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: Colors.grey.shade700,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}