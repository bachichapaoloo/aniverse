// ignore_for_file: public_member_api_docs, sort_constructors_first, deprecated_member_use
import 'package:aniverse/screens/animes_screen.dart';
import 'package:aniverse/screens/categories_screen.dart';
import 'package:aniverse/screens/search_screen.dart';
import 'package:aniverse/screens/widgets/settings_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    Key? key,
    this.index,
  }) : super(key: key);

  final int? index;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    if (widget.index != null) {
      _selectedIndex = widget.index!;
    }
    super.initState();
  }

  final _destinations = [
    const NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
    const NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
    const NavigationDestination(icon: Icon(Icons.category), label: 'Category'),
    const NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
  ];

  final _screens = const [
    AnimesScreen(),
    SearchScreen(),
    CategoriesScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
          elevation: 12,
          backgroundColor: Theme.of(context).dialogBackgroundColor,
          destinations: _destinations,
          selectedIndex: _selectedIndex,
          animationDuration: const Duration(milliseconds: 200),
          onDestinationSelected: (value) {
            setState(() {
              _selectedIndex = value;
            });
          }),
    );
  }
}
