import 'package:flutter/material.dart';



class ProgressAssignmentPage extends StatefulWidget {
  const ProgressAssignmentPage({super.key});

  @override
  State<ProgressAssignmentPage> createState() => _ProgressAssignmentPageState();
}

class _ProgressAssignmentPageState extends State<ProgressAssignmentPage> {
  double percent = 0.85; // 85%

  void increase() {
    setState(() {
      percent = (percent + 0.05).clamp(0.0, 1.0);
    });
  }

  void decrease() {
    setState(() {
      percent = (percent - 0.05).clamp(0.0, 1.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final percentText = "${(percent * 100).toInt()}%";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Assignment: Horizontal Progress"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Percent: $percentText",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),

            // ✅ HAB 1: Flutter built-in LinearProgressIndicator + text overlay
            const Text("Hab 1: LinearProgressIndicator",
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: LinearProgressIndicator(
                    value: percent,
                    minHeight: 18,
                    backgroundColor: Colors.grey.shade300,
                    valueColor: const AlwaysStoppedAnimation(Colors.blue),
                  ),
                ),
                Text(percentText,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),

            const SizedBox(height: 24),

            // ✅ HAB 2: Custom Container + FractionallySizedBox
            const Text("Hab 2: Custom (Container + FractionallySizedBox)",
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Container(
              height: 18,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Stack(
                children: [
                  FractionallySizedBox(
                    widthFactor: percent,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  Center(
                    child: Text(percentText,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: decrease,
                    child: const Text("Decrease"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: increase,
                    child: const Text("Increase"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
