import 'package:flutter/material.dart';
import '../screens/products_screen.dart';
import '../screens/users_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    ProductsScreen(),
    UsersScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() => _currentIndex = index);
          },
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          indicatorColor: colorScheme.primary.withValues(alpha: 0.1),
          height: 68,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.store_outlined, color: Colors.grey.shade400),
              selectedIcon: Icon(Icons.store_rounded, color: colorScheme.primary),
              label: 'Products',
            ),
            NavigationDestination(
              icon: Icon(Icons.people_outlined, color: Colors.grey.shade400),
              selectedIcon: Icon(Icons.people_rounded, color: colorScheme.primary),
              label: 'Users',
            ),
          ],
        ),
      ),
    );
  }
}
