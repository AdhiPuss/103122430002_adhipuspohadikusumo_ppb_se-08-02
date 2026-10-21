import 'package:flutter/material.dart';

void main() {
  runApp(const M5Listview());
}

class M5Listview extends StatelessWidget {
  const M5Listview({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Contoh ListView'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(8),
          scrollDirection: Axis.vertical,
          children: [
            Container(
              height: 600,
              width: 200,
              color: Colors.amber[600],
              child: const Center(
                child: Text('Entry A'),
              ),
            ),
            Container(
              height: 500,
              width: 200,
              color: Colors.amber[500],
              child: const Center(
                child: Text('Entry B'),
              ),
            ),
            Container(
              height: 400,
              width: 200,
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
