import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

import '../pages/home/home_page.dart';
import '../pages/profile/profile_page.dart';
import '../pages/search/search_page.dart';
import '../pages/tickets/tickets_page.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  final _pages = [
    const HomePage(),
    const SearchPage(),
    const TicketsPage(),
    const ProfilePage(),
  ];

  int _currentIndex = 0;

  void _onItemSelected(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemSelected,
        selectedItemColor: Colors.blueGrey,
        unselectedItemColor: const Color(0xFF526400),
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(FluentIcons.home_16_regular),
            activeIcon: Icon(FluentIcons.home_16_filled),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(FluentIcons.search_16_regular),
            activeIcon: Icon(FluentIcons.search_16_filled),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(FluentIcons.ticket_diagonal_16_regular),
            activeIcon: Icon(FluentIcons.ticket_diagonal_16_filled),
            label: 'Tickets',
          ),
          BottomNavigationBarItem(
            icon: Icon(FluentIcons.person_16_regular),
            activeIcon: Icon(FluentIcons.person_16_filled),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

/* */
