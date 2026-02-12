import 'package:flutter/material.dart';

class AlertExample extends StatelessWidget {
  const AlertExample({super.key});

  Future<void> _showMyAlert(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children:  [
            Icon(Icons.info_outline),
            SizedBox(width: 10),
            Text("Alert"),
          ],
        ),
        content: Text(
          "Welcome user 👋\nThis is a simple alert message.",
          style: TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.grey,
        elevation: 0,
        centerTitle: true,
        title:  Text(
          "Alert Simple Example",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: Center(
        child: ElevatedButton.icon(
          onPressed: () => _showMyAlert(context),
          icon:  Icon(Icons.notification_important_outlined),
          label:  Text(
            "Show Alert",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.black,
            padding:EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
    );
  }
}
