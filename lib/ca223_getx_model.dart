import 'package:get/get.dart';

class CounterApp extends GetxController {
  RxInt count = 0.obs;

  void increment() {
    count.value++;
  }
}
