import 'package:flutter/material.dart';
class TabTable extends StatelessWidget {
  const TabTable({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: DataTable(
            columns: const [
              DataColumn(label: Text("ID")),
              DataColumn(label: Text("Name")),
              DataColumn(label: Text("Class")),
            ],
            rows: const [
              DataRow(
                cells: [
                  DataCell(Text("1")),
                  DataCell(Text("haliimo")),
                  DataCell(Text("CA233")),
                ],
              ),
              DataRow(
                cells: [
                  DataCell(Text("2")),
                  DataCell(Text("nasro")),
                  DataCell(Text("CA224")),
                ],
              ),
              DataRow(
                cells: [
                  DataCell(Text("3")),
                  DataCell(Text("Kasim")),
                  DataCell(Text("CA221")),
                ],
              ),
              DataRow(
                cells: [
                  DataCell(Text("4")),
                  DataCell(Text("Ali")),
                  DataCell(Text("CA221")),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


