// main.dart
import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/info_page.dart';
import 'pages/contact_page.dart';
import 'pages/faq_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'বরবটি',
      theme: ThemeData(primarySwatch: Colors.green, fontFamily: 'Roboto'),
      home: MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // ✅ Correct order: হোম, জিজ্ঞাসা (FaqPage), তথ্য, ক্যামেরা
  final List<Widget> _pages = [
    HomePage(),   // হোম
    FaqPage(),    // জিজ্ঞাসা
    InfoPage(),   // তথ্য
    ContactPage(), // যোগাযোগ
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'হোম',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.help_outline),
            label: 'জিজ্ঞাসা',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: 'তথ্য',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            label: 'যোগাযোগ',
          ),
        ],
      ),
    );
  }
}
