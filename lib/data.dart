// import 'package:flutter/material.dart';
// // Screen-ka labaad
// import 'info.dart';
//
// class ChaP2 extends StatefulWidget {
//   const ChaP2({super.key});
//
//   @override
//   State<ChaP2> createState() => _ChaP2State();
// }
//
// class _ChaP2State extends State<ChaP2> {
//   String _selectedGender = "male";
//   String _selectedShift = "day shift";
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.blue,
//         title: Text("Form Example"),
//       ),
//       body: ListView(
//
//         padding: const EdgeInsets.all(10),
//         children: [
//           TextField(
//
//             decoration: InputDecoration(
//               labelText: "full Name  ",
//               labelStyle: TextStyle(fontSize: 25),
//               hint: Text("enter full Name "),
//               prefixIcon: Icon(Icons.person),
//               border: OutlineInputBorder(),
//             ),
//           ),
//           SizedBox(height: 10),
//           TextField(
//
//             decoration: InputDecoration(
//               labelText: "ID",
//               labelStyle: TextStyle(fontSize: 25),
//               hint: Text("enter ID"),
//               border: OutlineInputBorder(),
//             ),
//           ),
//           SizedBox(height: 10),
//           TextField(
//
//             decoration: InputDecoration(
//               labelText: "Class",
//               labelStyle: TextStyle(fontSize: 25),
//               border: OutlineInputBorder(),
//             ),
//             obscureText: true,
//           ),
//           SizedBox(height: 10),
//           Text("Select Gender" , style: TextStyle(fontSize: 25),),
//           Row(
//             children: [
//               Radio<String>(
//                 value: "female",
//                 groupValue: _selectedGender,
//                 onChanged: (value) {
//                   setState(() {
//                     _selectedGender = value!;
//                   });
//                 },
//               ),
//               Text("Female"),
//               Radio<String>(
//                 value: "male",
//                 groupValue: _selectedGender,
//                 onChanged: (value) {
//                   setState(() {
//                     _selectedGender = value!;
//                   });
//                 },
//               ),
//               Text("Male"),
//             ],
//           ),
//           SizedBox(height: 10),
//           Text("Select Time" , style: TextStyle(fontSize: 25 ),),
//           RadioListTile<String>(
//             title: Text("Full Time"),
//             // subtitle: Text("only night"),
//             value: "full Time",
//             groupValue: _selectedShift,
//             onChanged: (value) {
//               setState(() {
//                 _selectedShift = value!;
//               });
//             },
//           ),
//           RadioListTile<String>(
//             title: Text("part Time"),
//             // subtitle: Text("only day"),
//             value: "part Time",
//             groupValue: _selectedShift,
//             onChanged: (value) {
//               setState(() {
//                 _selectedShift = value!;
//               });
//             },
//           ),
//           SizedBox(height: 20),
//           ElevatedButton(
//             // onPressed: () {
//             //   // Navigate to Screen Two and send data
//             //   Navigator.push(
//             //     context,
//             //     MaterialPageRoute(
//             //       builder: (context) => info(
//             //         id: _idController.text,
//             //         username: _usernameController.text,
//             //         password: _passwordController.text,
//             //         gender: _selectedGender,
//             //         shift: _selectedShift,
//             //       ),
//             //     ),
//             //   );
//             // },
//             child: Text("Submit" , style:  TextStyle(fontSize:  25 ),),
//           )
//         ],
//       ),
//     );
//   }
// }
