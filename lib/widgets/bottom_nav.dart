import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {

    return BottomNavigationBar(
      backgroundColor: const Color.fromARGB(0, 11, 20, 26),
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.grey,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      items: [
        const BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
        const BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Calls'),
        const BottomNavigationBarItem(
          icon: Icon(Icons.history),
          label: 'Updates',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_work_outlined),
          label: 'Tools',
        ),
      ],
    );
  }
}
