import 'package:autehtification_app/screens/FormulaireDesDonnees.dart';
import 'package:flutter/material.dart';

import 'MaPageGraphique.dart';
import 'login.dart';
import 'logout.dart';

class SimpleBottomNavigation extends StatefulWidget {
  const SimpleBottomNavigation({super.key});

  @override
  State<SimpleBottomNavigation> createState() => _SimpleBottomNavigationState();
}

class _SimpleBottomNavigationState extends State<SimpleBottomNavigation> {
  int _selectedIndex = 0;
  final BottomNavigationBarType _bottomNavType =
      BottomNavigationBarType.shifting;
  final List<Widget> _pages = <Widget>[
    MyHomePage(title: "Formulaire des donner"),
    Center(child: MaPageGraphique()),

    const Center(
      child: Text("Page Liste des sceances", style: TextStyle(fontSize: 24)),
    ),
    SignInScreen(),
    SignUpScreen(),
    const Center(child: Text("Page Profil", style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xff6200ee),
        unselectedItemColor: const Color(0xff757575),
        type: _bottomNavType,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: _navBarItems,
      ),
    );
  }
}

const _navBarItems = [
  BottomNavigationBarItem(
    icon: Icon(Icons.home),
    activeIcon: Icon(Icons.home),
    label: 'Avant acceuil',
  ),
  BottomNavigationBarItem(
    icon: Icon(Icons.query_stats),
    activeIcon: Icon(Icons.query_stats),
    label: 'Statistique',
  ),

  BottomNavigationBarItem(
    icon: Icon(Icons.fitness_center),
    activeIcon: Icon(Icons.fitness_center),
    label: 'liste des seance ici ',
  ),
  BottomNavigationBarItem(
    icon: Icon(Icons.login),
    activeIcon: Icon(Icons.login),
    label: 'login',
  ),
  BottomNavigationBarItem(
    icon: Icon(Icons.logout),
    activeIcon: Icon(Icons.logout),
    label: 'Logout',
  ),
  BottomNavigationBarItem(
    icon: Icon(Icons.person_3),
    activeIcon: Icon(Icons.person),
    label: 'Profile',
  ),
];
