import 'package:final_project/features/applications/screens/applications_screen.dart';
import 'package:final_project/features/saved/screens/saved_screen.dart';
import 'package:final_project/features/search/screens/search_screen.dart';
import 'package:flutter/material.dart';

import '../../home/screens/home_screen.dart';
import '../../profile/screens/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final _pages = const [
    HomeScreen(),
SearchScreen(),
    SavedScreen(),
ApplicationsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
          onDestinationSelected: (index){
          setState(() {
            _currentIndex=index;
          });
          },
          destinations: [
            NavigationDestination(icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home'),
            NavigationDestination(
              icon: Icon(Icons.search),
              label: 'Search',
            ),
            NavigationDestination(
              icon: Icon(Icons.bookmark_border),
              selectedIcon: Icon(Icons.bookmark),
              label: 'Saved',
            ),
            NavigationDestination(
              icon: Icon(Icons.work_history_outlined),
              selectedIcon: Icon(Icons.work_history),
              label: 'Applications',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),

          ]),
    );
  }
}
