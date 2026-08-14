import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: const Color(0xff0B141A),
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.grey,
      items: [
        const BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
        const BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Calls'),
        const BottomNavigationBarItem(
          icon: Icon(Icons.history),
          label: 'Updates',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_repair_service_outlined),
          label: 'Tools',
        ),
      ],
    );
  }
}
