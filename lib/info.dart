import 'package:flutter/material.dart';

class ChaP2 extends StatefulWidget {

  const ChaP2({super.key});

  @override
  State<ChaP2> createState() => _ChaP2State();
}
class _ChaP2State extends State<ChaP2> {
  String _selectedGender = "male";
    bool option= false;
  bool option2= false;
  bool option3= false;
  bool option4= false;
   TextEditingController _dat=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text("information"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          TextField(
            decoration: InputDecoration(
              labelText: " Name  ",
              labelStyle: TextStyle(fontSize: 25),
              hint: Text("enter username "),
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 50),
          TextField(

            decoration: InputDecoration(
              labelText: "password",
              labelStyle: TextStyle(fontSize: 25),
              border: OutlineInputBorder(),
            ),

          ),
          SizedBox(height: 50),
          Text(" Gender" , style: TextStyle(fontSize: 25 , ),),
          Row(
            children: [
              Radio(
                activeColor: Colors.blue,
                value: "male",
                groupValue: _selectedGender,
                onChanged: (value) {
                  setState(() {
                    _selectedGender = value!;
                  });
                },
              ),
              Text("male"),
              Radio<String>(
                value: "female",
                groupValue: _selectedGender,
                onChanged: (value) {
                  setState(() {
                    _selectedGender = value!;
                  });
                },
              ),
              Text("female"),
            ],
          ),

          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {  },
            child: Text("send" , style:  TextStyle(fontSize:  25 , color: Colors.blue ),),
          ),
          ////
          //
          // check box

           Text("check box  " , style: TextStyle(fontSize:  30),),
             Row(
               children: [

             Checkbox(value:
             option,
                 onChanged:
                 (val) {
               setState(() {
                 option=val!;});

    }),
    ]
    ),
          // Text("check box  " , style: TextStyle(fontSize:  30),),
          Row(
              children: [

                Checkbox(
                  activeColor: Colors.blue,
                    value:
                option2,
                    onChanged:
                        (val2) {
                      setState(() {
                        option2=val2!;});

                    }),
              ]
          ),
          // check list
          CheckboxListTile(
            title: Text("muqdhsho"),
              subtitle: Text("somlia"),
              value:
          option3,
              onChanged:
              (val3){
              setState(() {
                option3 = val3!;
              });
            
              }),//close check box list

          /// date
          Padding(

            padding: const EdgeInsets.all(12.0),
            child:
            TextField(
              controller: _dat,
              decoration: InputDecoration(border:  OutlineInputBorder(),
              prefixIcon: Icon(Icons.calendar_month),
              hintText: "enter date"
              // suffixIcon: Icon(Icons.date_range),
            ),
              onTap: ()  async{
                DateTime? today_day = await showDatePicker
                  (context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2020),
                );
                // checken
                if(today_day!=null){

                  _dat.text= today_day.toString().split("")[0];
                }

              }

            )
          ),

          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration:
              InputDecoration(border:
              OutlineInputBorder(),

                  prefixIcon: Icon(Icons.alarm , size: 30, color: Colors.blue,),
                  hintText: "enter today time"
                // suffixIcon: Icon(Icons.date_range),
              ),
              // onTap: () async{
              //   var selectTime =await showDatePicker(context:
              //   context, firstDate:
              //   firstDate,
              //       lastDate:
              //       lastDate)
              //
              //
              // },

            ),
          )

        ],
    ),


      );

  }
}
