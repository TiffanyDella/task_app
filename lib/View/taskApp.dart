import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:task_app/View/Home/HomeScreen.dart';
import 'package:task_app/View/Settings/SettingsScreen.dart';

import 'MakePad/makePad_screen.dart';




class TaskApp extends StatefulWidget {
  const TaskApp({super.key});

  @override
  State<TaskApp> createState() => _TaskAppState();
}

class _TaskAppState extends State<TaskApp> {
  int _selectedPageIndex = 0;
  final PageController _pageController = PageController();

  static final List<Widget> _pages = [
    HomeScreen(),
    MakePadScreen(),
    SettingsScreen(),
  ];

    @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    if (_selectedPageIndex != index) {
      setState(() {
        _selectedPageIndex = index;
      });
    }
  }

    void _onNavBarTap(int index) {
    if (_selectedPageIndex != index) {
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 200),
        curve: Curves.ease,
      );
    }
  }

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: PageView(
          controller: _pageController,
          onPageChanged: _onPageChanged,
          physics: const BouncingScrollPhysics(),
          children: _pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          onTap: _onNavBarTap,
          currentIndex: _selectedPageIndex,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Главная"),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "Создать"),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Настройки"),
          ],
        ),
      ),
    );
  }
}