import 'package:c1220566/get_1.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';



class CA22_get extends StatelessWidget {
   CA22_get({super.key});
  final CouterApp controller=Get.put(CouterApp());

  @override
  Widget build(BuildContext context) {
    return SafeArea(child:
        Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.blue,
            title: Text("get"),
          ),
          // body: Column(
          //   children: [Text("hell :controller.increame())}
          //
          //   )],
          // ),
        )
    );
  }
}



