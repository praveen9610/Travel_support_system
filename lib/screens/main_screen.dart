// lib/screens/main_screen.dart
import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'location_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Order: Home, Location, Profile
  final List<Widget> _screens = const [
    HomeScreen(),
    LocationScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Only appBar for Home; others could show inside their own body if needed
      appBar: AppBar(
        title: Text(_getTitleForIndex(_currentIndex)),
        centerTitle: true,
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (newIndex) {
          setState(() {
            _currentIndex = newIndex;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: "Location",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  String _getTitleForIndex(int index) {
    switch (index) {
      case 0:
        return "Sri Lanka Elder Care Tours";
      case 1:
        return "Tour Locations";
      case 2:
        return "My Profile";
      default:
        return "Smart Elder Care Tourism";
    }
  }
}
