import 'package:flutter/material.dart';


class Tab_Ca223 extends StatefulWidget {
  const Tab_Ca223({super.key});

  @override
  State<Tab_Ca223> createState() => _Tab_Ca223State();
}

class _Tab_Ca223State extends State<Tab_Ca223> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          title: Text("helll"),
        ),
        body: Column(
          children: [
            TabBar(
                indicatorColor: Colors.green,
                labelColor: Colors.blue,
                unselectedLabelColor: Colors.grey,
                dividerColor: Colors.black,
                tabs: [
                  Tab(text:"home"),
                  Tab(text:"sereach"),
                  Tab(text:"profile`")
                ]),


            //         Expanded(child:
            //         TabBarView(
            //           children:[
            //         Center(
            //           child:
            //           Text("home"),
            //           ),
            //       Center(
            //         child:
            //         Text("serach"),
            //       ),
            //       Center(
            //         child:
            //         Text("profile"),
            //       ),
            //
            //
            //
            //
            //
            //     ],
            // )
            // )

            DataTable(


              columns:
              [
                DataColumn(label: Text("Id"))
                ,DataColumn(label: Text("Name"))
                ,DataColumn(label: Text("Age")),
                DataColumn(label: Text("Actions")),
              ],
              rows: [
                DataRow(cells: [
                  DataCell(Text("1")),
                  DataCell(Text("Haliimo")),
                  DataCell(Text("21")),
                  // DataCell(Text("edit")),
                  DataCell(
                    Chip(label: Text("edit" , style: TextStyle(fontSize: 20)),
                      backgroundColor: Colors.red, ),
                  ),



                ]),
                DataRow(cells: [
                  DataCell(Text("2")),
                  DataCell(Text("Ayaan")),
                  DataCell(Text("19")),
                  // DataCell(Text("edit")),
                  DataCell(
                    Chip(label: Text("edit" , style: TextStyle(fontSize: 20),), backgroundColor: Colors.red),
                  ),
                ]),

                DataRow(cells: [
                  DataCell(Text("3")),
                  DataCell(Text("Abdi")),
                  DataCell(Text("25")),
                  DataCell(Text("edit")),
                  // DataCell(
                  //   Chip(label: Text("edit"), backgroundColor: Colors.green),
                  // ),
                ]),
              ],
            ),

            // Text(
            //   "how to use selectable text widget....",
            //   style: TextStyle(fontSize: 20),
            // ),
            // SizedBox(height: 30),
            // SelectableText(
            //   "something is here something is here something is here something is here something is here something is here something is here something is here",
            // ),

          ],
        ),
      ),
    );
  }
}

