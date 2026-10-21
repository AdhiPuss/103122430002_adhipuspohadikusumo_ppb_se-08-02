
import 'package:flutter/material.dart';

void main() {
  runApp(const M5ListviewBuilder());
}

class M5ListviewBuilder extends StatelessWidget {
  const M5ListviewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Contoh ListView'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(8),
          children: [
            Container(
              height: 50,
              color: Colors.amber[600],
              child: const Center(
                child: Text('Entry A'),
              ),
            ),
            Container(
              height: 50,
              color: Colors.amber[500],
              child: const Center(
                child: Text('Entry B'),
              ),
            ),
            Container(
              height: 50,
              color: Colors.amber[100],
              child: const Center(
                child: Text('Entry C'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
