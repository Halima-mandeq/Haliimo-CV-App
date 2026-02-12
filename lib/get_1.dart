import 'package:get/get.dart';

class CouterApp extends GetBuilderState{
  var count = 0.obs;//reactive
 void increame(){
   count.value++;
 }


}