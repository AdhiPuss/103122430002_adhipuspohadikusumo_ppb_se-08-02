import 'package:flutter/material.dart';

class M6Textfield extends StatefulWidget {
  const new({super.key});

  @override
  State<M6Textfield> createState() => _M6TextfieldState();
}

class _M6TextfieldState extends State<M6Textfield> {
  String nama = "Adhi Puspo H";

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();

    return Scaffold(body: Column(children: [
      Text(nama),
      TextFormField(
        controller: controller,
        // onChanged: (value)=>setState(() {
        //   nama = value;
        // }),
      ),
      IconButton(
        onPressed: ()=>setState(() {
          nama = controller.text;
        }),
        icon: Icon(Icons.upload),
      )
    ],
  ),
);
  }
}