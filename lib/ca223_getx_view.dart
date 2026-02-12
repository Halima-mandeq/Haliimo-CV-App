import 'package:c1220566/Temp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'ca223_getx_model.dart';
class Ca223Getx extends StatelessWidget {
  Ca223Getx({super.key});
  final CounterApp controller = Get.put(CounterApp());
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(backgroundColor: Colors.teal, title: const Text("GetX")),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => Text(
              "Number: ${controller.count.value}",
              style: const TextStyle(fontSize: 30),
            )),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.to(() => const Temp()),
              child: const Text("Go to next screen"),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: controller.increment,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

// class Temp extends StatelessWidget {
//   const Temp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Temp Screen")),
//       body: const Center(child: Text("Welcome to Temp Screen")),
//     );
//   }
// }
