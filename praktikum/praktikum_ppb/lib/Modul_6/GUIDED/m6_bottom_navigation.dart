import 'package:flutter/material.dart';

class M6BottomNavigation extends StatefulWidget {
  const new({super.key});

  @override
  State<M6BottomNavigation> createState() => _M6BottomNavigationState();
}

class _M6BottomNavigationState extends State<M6BottomNavigation> {
  List pages = [
    Center(child: Text("Halanan Pertama")),
    Center(child: Text("Halanan Kedua")),
    Center(child: Text("Halanan Ketiga")),
  ];

  int index = 0;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: index,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
            BottomNavigationBarItem(icon: Icon(Icons.ad_units), label: "Units"),
          ],
          onTap: (idx) => setState(() {
            index = idx;
          }),
        ),
      );
    }
}