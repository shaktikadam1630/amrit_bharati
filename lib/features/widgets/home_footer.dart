import 'package:flutter/material.dart';

class HomeFooter extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const HomeFooter({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor: const Color(0xFFF26522),
      unselectedItemColor: Colors.grey,
      onTap: onTap,
      items: [
        BottomNavigationBarItem(
          icon: Image.asset(
            'lib/assets/images/home.png',
            width: 24,
            height: 24,
            fit: BoxFit.contain,
          ),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(
            'lib/assets/images/category.png',
            width: 24,
            height: 24,
            fit: BoxFit.contain,
          ),
          label: 'Categories',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(
            'lib/assets/images/order.png',
            width: 24,
            height: 24,
            fit: BoxFit.contain,
          ),
          label: 'Orders',
        ),
      ],
    );
  }
}
