import 'package:flutter/material.dart';

class SearchBox extends StatelessWidget {
  const SearchBox({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 45,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: const Color.fromARGB(172, 38, 41, 43),
        borderRadius: BorderRadius.circular(30),
      ),

      child: const Row(
        children: [
          Icon(Icons.search, color: Color.fromARGB(255, 85, 84, 84)),
          SizedBox(width: 14),
          Text('Search...', style: TextStyle(color: Color.fromARGB(255, 85, 84, 84), fontSize: 16)),
        ],
      ),
    );
  }
}
