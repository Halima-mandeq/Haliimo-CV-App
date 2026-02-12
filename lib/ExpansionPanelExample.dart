import 'package:flutter/material.dart';


class ExpansionPanelWorking extends StatelessWidget {
  const ExpansionPanelWorking({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expansion Panel")),
      body: SingleChildScrollView(
        child: ExpansionPanelList.radio(
          children: [
            ExpansionPanelRadio(
              value: 1,
              canTapOnHeader: true,
              headerBuilder: (context, isExpanded) {
                return const ListTile(
                  title: Text("Qaybta 1 (taabo)"),
                  subtitle: Text("Taabo si uu u furo/xirmo"),
                );
              },
              body: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "Halkan waa content-ka oo soo baxaya marka la furo.",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            ExpansionPanelRadio(
              value: 2,
              canTapOnHeader: true,
              headerBuilder: (context, isExpanded) {
                return const ListTile(
                  title: Text("Qaybta 2 (taabo)"),
                );
              },
              body: const Padding(
                padding: EdgeInsets.all(16),
                child: Text("Qaybta 2 content-keeda."),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
