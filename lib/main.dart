import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  State createState() => _State();
}

class _State extends State<MyApp> {
  int _currentIndex = 1;

  final List<Widget> _pages = [
    Center(child: Text("Scan RFID", style: TextStyle(fontSize: 24))),
    Center(child: Text("Access Logs", style: TextStyle(fontSize: 24))),
    Center(child: Text("Settings", style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('TechnoKeeper'),
          backgroundColor: const Color.fromARGB(255, 25, 64, 84),
          foregroundColor: Colors.white,
        ),
        body: _pages[_currentIndex],
        bottomNavigationBar: ConvexAppBar(
          style: TabStyle.flip, // You can try TabStyle.react, TabStyle.titled, etc.
          backgroundColor: const Color.fromARGB(255, 25, 64, 84),
          activeColor: Colors.tealAccent,
          color: Colors.white,
          items: [
            TabItem(icon: Icons.qr_code_scanner, title: "Scan"),
            TabItem(icon: Icons.security, title: "Logs"),
            TabItem(icon: Icons.settings, title: "Settings"),
          ],
          initialActiveIndex: _currentIndex,
          onTap: (int i) {
            setState(() {
              _currentIndex = i;
            });
          },
        ),
      ),
    );
  }
}
