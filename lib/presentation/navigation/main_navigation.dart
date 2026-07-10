// main_navigation.dart
import 'package:flutter/material.dart';
import '../pages/cashier/cashier_page.dart';
import '../pages/profile/profile_page.dart';

// ======================== STYLES CLASS ========================
class MainNavigationStyles {
  // Container decoration untuk bottom navigation bar
  static BoxDecoration containerDecoration = BoxDecoration(
    color: Colors.white,
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(0.3),
        spreadRadius: 1,
        blurRadius: 5,
        offset: const Offset(0, -2),
      ),
    ],
  );

  // Colors
  static const Color backgroundColor = Colors.white;
  static const Color selectedItemColor = Colors.black;
  static Color unselectedItemColor = Colors.grey[600]!;

  // Text styles
  static const TextStyle selectedLabelStyle = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 12,
  );

  static const TextStyle unselectedLabelStyle = TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 12,
  );

  // Bottom navigation bar items
  static const List<BottomNavigationBarItem> bottomNavigationBarItems = [
    BottomNavigationBarItem(
      icon: Icon(Icons.store),
      activeIcon: Icon(Icons.store, size: 28),
      label: 'Kasir',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person_outline),
      activeIcon: Icon(Icons.person, size: 28),
      label: 'Profile',
    ),
  ];
}

// ======================== MAIN WIDGET CLASS ========================
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const CashierPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: MainNavigationStyles.containerDecoration,
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: MainNavigationStyles.backgroundColor,
          selectedItemColor: MainNavigationStyles.selectedItemColor,
          unselectedItemColor: MainNavigationStyles.unselectedItemColor,
          selectedLabelStyle: MainNavigationStyles.selectedLabelStyle,
          unselectedLabelStyle: MainNavigationStyles.unselectedLabelStyle,
          items: MainNavigationStyles.bottomNavigationBarItems,
        ),
      ),
    );
  }
}
