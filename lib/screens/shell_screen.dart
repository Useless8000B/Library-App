import 'package:flutter/material.dart';
import 'package:library_app/navigation/bottom_navigator.dart';
import 'package:library_app/screens/account_screen.dart';
import 'package:library_app/screens/catalog_screen.dart';
import 'package:library_app/screens/home_screen.dart';
import 'package:library_app/widgets/app_bar_widget.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const CatalogScreen(),
    const AccountScreen(),
  ];

  void navigate(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(),
      bottomNavigationBar: BottomNavigator(
        currentIndex: _currentIndex,
        onTap: navigate,
      ),

      body: IndexedStack(index: _currentIndex, children: _pages),
    );
  }
}
