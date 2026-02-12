import 'package:flutter/material.dart';

import 'Ass2.dart';

// Main App with TabBar
class TabbarCa223 extends StatefulWidget {
  const TabbarCa223({super.key});

  @override
  State<TabbarCa223> createState() => _TabbarCa223State();
}

class _TabbarCa223State extends State<TabbarCa223> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 3, // 3 tabs
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: Colors.green,
            title: const Text(
              "ass2",
              style: TextStyle(fontSize: 25, color: Colors.white),
            ),
            bottom: const TabBar(
              tabs: [
                Tab(text: "DataTable"),
                Tab(text: "home"),
                Tab(text: "Profile"),
              ],
            ),
          ),
          body:  TabBarView(
            children: [
              TabTable(),
              SearchPage(),
              ProfilePage(),
            ],
          ),

          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: Colors.green,
            selectedItemColor: Colors.red,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: "DataTable",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Profile",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: "Search",
              ),
            ],
          ),
        ),
      ),
    );
  }
}




class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Home",
        style: TextStyle(fontSize: 25),
      ),
    );
  }
}


// Search Tab placeholder
class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Search Page",
        style: TextStyle(fontSize: 25),
      ),
    );
  }
}

// Profile Tab placeholder
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Profile Page",
        style: TextStyle(fontSize: 25),
      ),
    );
  }
}


