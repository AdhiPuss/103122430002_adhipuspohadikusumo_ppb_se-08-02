import 'package:flutter/material.dart';

void main() {
  runApp(const M5GridviewExtend());
}

class M5GridviewExtend extends StatelessWidget {
  const M5GridviewExtend({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Contoh GridView.extent'),
        ),
        body: GridView.extent(
          maxCrossAxisExtent: 150, // Lebar maksimum tiap item
          padding: const EdgeInsets.all(20),
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: List.generate(8, (index) {
            return Container(
              alignment: Alignment.center,
              color: Colors.green[100 * ((index % 8) + 1)],
              child: Text('Item ${index + 1}'),
            );
          }),
        ),
      ),
    );
  }
}
