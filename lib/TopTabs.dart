import 'package:flutter/material.dart';

class TopTabs extends StatelessWidget {
  const TopTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          const Icon(Icons.home, color: Colors.blue, size: 28),
          Icon(Icons.people_outline, color: Colors.grey[700], size: 28),
          Icon(Icons.ondemand_video, color: Colors.grey[700], size: 28),
          Icon(Icons.storefront_outlined, color: Colors.grey[700], size: 28),
          Stack(
            children: const [
              Icon(Icons.notifications_outlined, size: 28),
              Positioned(
                right: 0,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.red,
                  child: Text(
                    "44",
                    style: TextStyle(fontSize: 10, color: Colors.white),
                  ),
                ),
              )
            ],
          ),
          const CircleAvatar(radius: 14),
        ],
      ),
    );
  }
}
