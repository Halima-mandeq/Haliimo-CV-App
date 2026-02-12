import 'package:flutter/material.dart';

class PracticalOne extends StatefulWidget {
  const PracticalOne({super.key});

  @override
  State<PracticalOne> createState() => _PracticalOneState();
}

class _PracticalOneState extends State<PracticalOne> {
  // variable that holds index number for each page or item
  int _selectedIndex = 0;

  // list of pages
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      // Home page with ListTile
      Column(
        children: [
          ListTile(
            onTap: () {},
            leading: const Icon(Icons.settings, size: 50),
            title: const Text("Part 1 shekada shalay"),
            subtitle: const Text("60k views"),
            trailing: const Icon(Icons.edit),
          ),
        ],
      ),
      // Search page
      const Center(
        child: Text(
          "setting Page   hawban ",
          style: TextStyle(fontSize: 30),
        ),
      ),
      // Profile page
      const Center(
        child: Text(
          "Profile Page",
          style: TextStyle(fontSize: 30),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purpleAccent,
        title: const Text("Bottom NavBar Demo"),
      ),
      body: _pages[_selectedIndex], // <-- body changes with selectedIndex
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        backgroundColor: Colors.amberAccent,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black,
        onTap: (index) {
          setState(() {
            _selectedIndex = index; // update selected index
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Setting"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
