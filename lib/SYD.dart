import 'package:flutter/material.dart';
class lesson1 extends StatelessWidget {
  const lesson1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  Scaffold(
      appBar: AppBar(title:  Text("lesson 1"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
        body: Center(
          child: Text("heeh"),
        ),
    ),
    );
  }
}
