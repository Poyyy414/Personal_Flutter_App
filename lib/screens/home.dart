import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) throw 'Could not launch $url';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/guitar_background.jpg', fit: BoxFit.cover),
          
          Container(color: const Color(0x99000000)), 
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: const CircleAvatar(radius: 65, backgroundImage: AssetImage('assets/profile.jpg')),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Ampoy",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.2),
                ),
               
                const Text(
                  "Computer Science Student & Musician",
                  style: TextStyle(fontSize: 16, color: Colors.white70, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _socialButton("GitHub", Icons.code, "https://github.com/Poyyy414"),
                    const SizedBox(width: 16),
                    _socialButton("LinkedIn", Icons.work, "https://www.linkedin.com/in/john-paul-cambiado-68284b324/"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _socialButton(String label, IconData icon, String url) {
    return ElevatedButton.icon(
      onPressed: () => _launchURL(url),
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
  }
}