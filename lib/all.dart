import 'package:flutter/material.dart';

import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
class PracticalTwo extends StatefulWidget {
  const PracticalTwo({super.key});
  @override
  State<PracticalTwo> createState() => _PracticalTwoState();
}
class _PracticalTwoState extends State<PracticalTwo> {
  String _selectVal = "male";
  String _selectValues = "hargeisa";
  //checkbox variables
  bool option1 = false;
  bool option2 = true;
  bool option3 = false;
  bool option4 = false;

  //date and time controller
  TextEditingController _date = TextEditingController();
  TextEditingController _time = TextEditingController();
  //swich bar
   bool isOn =false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text("user information"),
      ),

      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                labelStyle: TextStyle(fontSize: 30),
                border: OutlineInputBorder(),
                label: Text("name"),
                hint: Text("enter ur name"),
                hintStyle: TextStyle(fontSize: 23),
                prefixIcon: Icon(Icons.person),
                suffixIcon: Icon(Icons.visibility),
              ),
              // maxLines: 10,
              keyboardType: TextInputType.phone,
            ),

            //password
          ),
          SizedBox(height: 20),
          //password
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                label: Text("password"),
                hintText: "enter ur password",
                suffixIcon: Icon(Icons.visibility_off),
                prefixIcon: Icon(Icons.lock),
              ),
              obscureText: true,
              // readOnly: true,
              // enabled: false,
              // maxLength: 4,
              // maxLines: 5,
            ),
          ),

          //radio btn part
          Row(
            children: [
              Radio(
                groupValue: _selectVal,
                value: "male",
                onChanged: (val) {
                  setState(() {
                    _selectVal = val.toString();
                  });
                },
              ),
              Text("male"),
              SizedBox(width: 20),
              Radio(
                groupValue: _selectVal,
                value: "female",
                onChanged: (newVal) {
                  setState(() {
                    _selectVal = newVal.toString();
                  });
                },
              ),
              Text("female"),
            ],
          ),

          // //radioListile
          // RadioListTile(
          //   title: Text("somalia"),
          //   subtitle: Text("dooro dalkaaga"),
          //   value: "somalia",
          //   groupValue: _selectValues,
          //   onChanged: (newVal) {
          //     setState(() {
          //       _selectValues = newVal!;
          //     });
          //   },
          // ),
          //
          // RadioListTile(
          //   activeColor: Colors.blue,
          //   title: Text("hargeysa"),
          //   subtitle: Text("caasimaada labaad ee ...."),
          //   value: "hargeysa",
          //   groupValue: _selectValues,
          //   onChanged: (val) {
          //     setState(() {
          //       _selectValues = val.toString();
          //     });
          //   },
          // ),

          //checkbox
          Text("select countries", style: TextStyle(fontSize: 30)),
          Row(
            children: [
              Checkbox(
                value: option1,
                onChanged: (val) {
                  setState(() {
                    //update option1 variable
                    option1 = val!;
                  });
                },
              ),
              Text("somali"),
            ],
          ),
          Row(
            children: [
              Checkbox(
                value: option2,
                onChanged: (newVal) {
                  setState(() {
                    //update op2
                    option2 = newVal!;
                  });
                },
              ),
              Text("kenya"),
            ],
          ),
          //using checkboxListTile
          Text("select ur skills", style: TextStyle(fontSize: 30)),
          CheckboxListTile(
            title: Text("web development"),
            subtitle: Text("front and back end"),
            value: option3,
            onChanged: (newOp3) {
              setState(() {
                option3 = newOp3!;
              });
            },
          ),
          CheckboxListTile(
            activeColor: Colors.amber,
            title: Text("mobile development"),
            subtitle: Text("flutter or react native"),
            value: option4,
            onChanged: (newOp3) {
              setState(() {
                option4 = newOp3!;
              });
            },
          ),

          //date picker
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _date,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Date of Birth"),
                hintText: "enter date of birth",
                prefixIcon: Icon(
                  Icons.calendar_month,
                  size: 40,
                  color: Colors.blue,
                ),
              ),
              onTap: () async {
                //show date picker
                DateTime? todayDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(21000),
                );
                //              //checking
                if (todayDate != null) {
                  _date.text = todayDate.toString().split(" ")[0];
                }
              },
            ),
          ),
          // Padding(
          //   padding: const EdgeInsets.all(12.0),
          //   child: TextField(
          //     controller: _time,
          //     decoration: InputDecoration(
          //       border: OutlineInputBorder(),
          //       label: Text("time "),
          //       hintText: "enter time of birth",
          //       prefixIcon: Icon(Icons.alarm, size: 40, color: Colors.blue),
          //     ),
          //
          //     onTap: () async {
          //       var todayTime = await (
          //       context: context,
          //       initialTime: TimeOfDay.now(),
          //       );
          //
          //       if (todayTime != null) {
          //         setState(() {
          //           _time.text = todayTime.toString();
          //         });
          //       }
          //     },
          //   ),
          // ),
          //swich
          Switch(value:
          isOn,
              onChanged:
              (val){
            setState(() {
              isOn=val;
            });
              }),
           // Text("is swich is "  , style: TextStyle(fontSize: 20),),

        // CircularProgressIndicator()
    // CircularPercentIndicator(
    // radius: 60.0,
    // lineWidth: 8.0,
    // percent: 0.7,
    // center: Text("70%"),
    // progressColor: Colors.blue,
    // ),
    // Center(
    // child: CircularPercentIndicator(
    // radius: 80.0,
    // lineWidth: 10.0,
    // percent: .25,
    // center: Text(
    // "50%",
    // style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    // ),
    // progressColor: Colors.green,
    // backgroundColor: Colors.black45,
    // circularStrokeCap: CircularStrokeCap.square,
    // ),
    // ),

    // CircularPercentIndicator(
    // radius: 70.0,
    // lineWidth: 8.0,
    // percent: 0.85,
    // // animation: true,'
    // // animationDuration: 100,
    // center: Text("85%"),
    // progressColor: Colors.blue,
    // ),
          LinearPercentIndicator(
            lineHeight: 30.0,
            percent: 0.5,
            center: const Text("85%"),
            barRadius: const Radius.circular(10),
            backgroundColor: Colors.grey,
            progressColor: Colors.blue,
          )




          //       LoadingAnimationWidget.staggeredDotsWave(
    // color: Colors.green, size: 50,)








    ],
      ),
    );
  }
}