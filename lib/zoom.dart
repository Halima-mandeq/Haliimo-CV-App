import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';



class SimpleDrawer extends StatefulWidget {
  const SimpleDrawer({super.key});

  @override
  State<SimpleDrawer> createState() => _SimpleDrawerState();
}

class _SimpleDrawerState extends State<SimpleDrawer> {
  final ZoomDrawerController _controller = ZoomDrawerController();

  @override
  Widget build(BuildContext context) {
    return ZoomDrawer(
      controller: _controller,
      menuScreen:  MenuPage(),
      mainScreen: HomePage(
        onMenu: () => _controller.toggle?.call(), // ✅ open/close
      ),
    );
  }
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.grey,
      body: Center(
        child: Text(
          "MENU",
          style: TextStyle(color: Colors.white, fontSize: 28),
        ),
      ),
    );
  }
}
class HomePage extends StatelessWidget {
  final VoidCallback onMenu;
  const HomePage({super.key, required this.onMenu});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: onMenu, // ✅
        ),
      ),
      body: const Center(
        child: Text("Home Scren", style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
