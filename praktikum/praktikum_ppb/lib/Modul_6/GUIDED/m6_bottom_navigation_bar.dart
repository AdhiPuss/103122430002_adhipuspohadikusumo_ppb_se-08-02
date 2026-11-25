import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Contoh Google Fonts'),
        ),
        body: Center(
          child: Text(
            'Hello Flutter!',
            style: GoogleFonts.lobster(fontSize: 32),
          ),
        ),
      ),
    );
  }
}