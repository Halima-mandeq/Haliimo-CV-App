//
// import "package:flutter/material.dart";
// import 'package:get/get.dart';
//
// import 'ca223_getx_model.dart';
//
// class Ca223Getx extends StatelessWidget {
//   Ca223Getx({super.key});
//   final CounterApp controller = Get.put(CounterApp());
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         appBar: AppBar(backgroundColor: Colors.teal, title: Text("get x")),
//
//         body: Column(
//           children: [
//             Obx(
//                   () => Text(
//                 "NUmber : ${controller.count.value}",
//                 style: TextStyle(fontSize: 30),
//               ),
//             ),
//
//             ElevatedButton(
//               onPressed: () {
//                 //navigator
//                 Get.to(Temp());
//               },
//               child: Text("go to next screen"),
//             ),
//           ],
//         ),
//         floatingActionButton: FloatingActionButton(
//           onPressed: controller.increment,
//           child: Icon(Icons.add),
//         ),
//       ),
//     );
//   }
// }