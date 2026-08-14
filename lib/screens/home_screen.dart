import 'package:flutter/material.dart';
import '../data/chats_data.dart';
import '../widgets/search_bar.dart';
import '../widgets/chat_item.dart';
import '../widgets/bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff0B141A),
        title: const Text('WhatsApp'),
        actions: [
          IconButton(icon: const Icon(Icons.camera_alt), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),

      body: Column(
        children: [
          const SearchBox(),
          const ListTile(
            leading: Icon(
              Icons.archive,
              color: Color.fromARGB(255, 124, 129, 129),
            ),
            title: Text('Archived', style: TextStyle(color: Color.fromARGB(255, 124, 129, 129))),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: chats.length,
              itemBuilder: (c, i) => ChatItem(chat: chats[i]),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

        child: Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()..scale(-1.0, 1.0),
          child: const Icon(Icons.add_comment_rounded, color: Colors.black),
        ),

        onPressed: () {},
      ),

      bottomNavigationBar: const BottomNav(),
    );
  }
}
