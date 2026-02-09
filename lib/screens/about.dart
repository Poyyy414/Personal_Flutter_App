import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Card(
            elevation: 0,
            color: Colors.deepPurple[50],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const Icon(Icons.person_pin, size: 50, color: Colors.deepPurple),
                  const SizedBox(height: 16),
                  const Text(
                    "Hi! I'm Ampoy, a developer who loves building apps that look as good as they work. When I'm not coding, I'm rocking out with my guitar.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, height: 1.6, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Technical Stack", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              _skillChip("Flutter", "assets/flutter.png"),
              _skillChip("Node.js", "assets/node.jpg"),
              _skillChip("React", "assets/react.png"),
              _skillChip("Python", "assets/python.jpg"),
              _skillChip("C++", "assets/cpp.png"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _skillChip(String name, String path) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(50),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000), 
            blurRadius: 8,
            offset: Offset(0, 2),
          )
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(path, width: 24, height: 24),
          const SizedBox(width: 8),
          Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}