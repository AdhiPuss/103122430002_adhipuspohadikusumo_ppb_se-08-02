import 'package:flutter/material.dart';
import 'package:mod5_103122430002/m5_gridview_count.dart';
import 'package:mod5_103122430002/m5_gridview_builder.dart';
import 'package:mod5_103122430002/m5_gridview_extend.dart';
import 'package:mod5_103122430002/m5_listview.dart';
import 'package:mod5_103122430002/m5_listview_separated.dart';
import 'package:mod5_103122430002/m5_listview_separated.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(body: SafeArea(child: M5ListviewSeparated())),
    );
  }
}
