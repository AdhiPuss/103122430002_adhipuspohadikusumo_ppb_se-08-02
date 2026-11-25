import 'package:flutter/material.dart';
// import 'package:praktikum_ppb/Modul_7/GUIDED/m7_model.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FirstPage());
  }
}

class FirstPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    String nama = "Adhi";
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            Text("Ini page pertama"),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => SecondPage(nama: nama))
              ), 
              child: Text("Go to second page")
            )
          ],
        )
      )
    );
  }
}

class SecondPage extends StatelessWidget {
  final String nama;
  const SecondPage({super.key, required this.nama});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            Text("Ini page kedua"),
            Text("Nama saya $nama"),
            ElevatedButton(
              onPressed: () => Navigator.push( 
                context, 
                MaterialPageRoute(builder: (context) => FirstPage())
              ), 
              child: Text("Go to first page")
            )
          ],
        )
      )
    );
  }
}