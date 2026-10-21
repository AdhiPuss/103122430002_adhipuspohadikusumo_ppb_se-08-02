import 'package:flutter/material.dart';

class M5GridviewCount extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    List items = ["A", "B", "c", "D", "E", "F"];

    return GridView.count(
      crossAxisCount: 2,
      children: [
        for (int i = 0; i < items.length; i++) 
          Container(
            color: Colors.red[100 * ((i % 8) + i)],
            child: Text("${items[i % 5]}"),
        ),
      ],
    );
  }
}