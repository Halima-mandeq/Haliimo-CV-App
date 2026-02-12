import 'package:flutter/material.dart';
class cha_p2 extends StatefulWidget {
  const cha_p2({super.key});

  @override
  State<cha_p2> createState() => _cha_p2State();
}

class _cha_p2State extends State<cha_p2> {
  String _select = "male";
  String _sekectshift= "day";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("text fielf"),
      ),
      body: ListView(
        children: [
          Padding(padding:const EdgeInsets.all(10.0),
           child: TextField(
             decoration: InputDecoration(
               border: OutlineInputBorder(),

                label: Text("full name"),
               labelStyle: TextStyle(fontSize: 25),
               hint: Text("enter username "),
               prefixIcon: Icon(Icons.person),
               // suffixIcon: Icon(Icons.visibility),

           ),
             // maxLength: 6,
             // enabled: false,
             // readOnly: true,
             // maxLines: 5,
             //    obscureText: true,
          ),
          ),
         Padding(
           padding: const EdgeInsets.all(12.0),
           child: TextField(
             decoration:
             InputDecoration(
                 border:
                 OutlineInputBorder(),
               labelStyle: TextStyle(fontSize: 25),
               label: Text("passaword"),
               hint: Text("enter password "),
              prefixIcon: Icon(Icons.lock),
               suffixIcon: Icon(Icons.visibility),

             ),
             keyboardType: TextInputType.phone,
             obscureText: true,
             maxLength: 8,
           ),
         ),
          /// RADIo btn
          
            Row(
        children: [
          Radio(
             activeColor: Colors.red,
            value: "female",

             groupValue: _select,
            onChanged: (newval){
            setState(() {

         _select = newval.toString();
            });

            },

          ),
          Text("female"),


        ],
      ),
          Row(
            children: [
              Radio(
                activeColor: Colors.red,
                value: "male",

                groupValue: _select,
                onChanged: (newval){
                  setState(() {

                    _select = newval.toString();
                  });

                },

              ),
              Text("male"),


            ],
          ),
          // radio listle\
          RadioListTile(
            groupValue: _sekectshift,
            onChanged: (newAgument){
              setState(() {
                _sekectshift =newAgument.toString();
              });
            },
            subtitle: Text("only night"),
            value: 
              
          "nigh shift" , title:  Text("night shift"),),
          RadioListTile(
            groupValue: _sekectshift,
            onChanged: (newAgument){
              setState(() {
                _sekectshift =newAgument.toString();
              });
            },
            subtitle: Text("only  day"),
            value:
            "day shift" , title:  Text("day shift"),)

        ],
      ),
    );
  }
}
