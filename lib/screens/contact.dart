import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 30),
        const Text(
          "Get in Touch",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        ListTile(
          leading: const Icon(Icons.email),
          title: const Text("Email"),
          subtitle: const Text("jpcambiado@ncf.edu.ph"),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.link),
          title: const Text("LinkedIn"),
          subtitle: const Text("linkedin.com/in/jpcambiado"),
          onTap: () {},
        ),
      ],
    );
  }
}
