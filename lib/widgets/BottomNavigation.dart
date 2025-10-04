import 'package:flutter/material.dart';
import 'package:oladoc/BottomNavigationBar/Appointment.dart';
import 'package:oladoc/BottomNavigationBar/Healthzone.dart';
import 'package:oladoc/BottomNavigationBar/Records.dart';
import 'package:oladoc/BottomNavigationBar/HomeScreen.dart';
import 'package:oladoc/Colors/AppColors.dart';

class Bottomnavigation extends StatefulWidget {
  const Bottomnavigation({super.key});

  @override
  State<Bottomnavigation> createState() => _BottomnavigationState();
}

class _BottomnavigationState extends State<Bottomnavigation> {

  int _selectedIndex = 0;

  final List<Widget> _screens =  [
    HomeScreen(),
    Appointment(),
    Records(),
    HealthZone(),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: Colors.black,
        selectedFontSize: 14,
        unselectedFontSize: 12,
        elevation: 10,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.date_range),
            label: "Appointment",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.file_copy),
            label: "Records",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.health_and_safety),
            label: "Healthzone",
          ),
        ],
      ),
    );
  }
}
