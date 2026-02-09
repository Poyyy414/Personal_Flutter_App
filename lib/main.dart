import 'package:flutter/material.dart';
import 'screens/about.dart';
import 'screens/contact.dart';
import 'screens/education.dart';
import 'screens/hobbies.dart';
import 'screens/home.dart';

void main() => runApp(const MyPersonalApp());

class MyPersonalApp extends StatelessWidget {
  const MyPersonalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const MainHolder(),
    );
  }
}

class MainHolder extends StatefulWidget {
  const MainHolder({super.key});

  @override
  State<MainHolder> createState() => _MainHolderState();
}

class _MainHolderState extends State<MainHolder> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const AboutScreen(),
    const EducationScreen(),
    const HobbiesScreen(),
    const ContactScreen(),
  ];

  final List<String> _titles = [
    'Home',
    'About Me',
    'Education',
    'Hobbies',
    'Contact',
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      body: _pages[_selectedIndex],
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Text(
                'My Portfolio',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            _drawerTile(Icons.home, 'Home', 0),
            _drawerTile(Icons.person, 'About', 1),
            _drawerTile(Icons.school, 'Education', 2),
            _drawerTile(Icons.palette, 'Hobbies', 3),
            _drawerTile(Icons.contact_mail, 'Contact', 4),
          ],
        ),
      ),
    );
  }

  ListTile _drawerTile(IconData icon, String title, int index) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      selected: _selectedIndex == index,
      onTap: () => _onItemTapped(index),
    );
  }
}
