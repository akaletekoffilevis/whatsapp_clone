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
        title: const Text('WhatsApp'),
        actions: [
          IconButton(icon: const Icon(Icons.camera_alt), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),

      body: Column(
        children: [
          const SearchBox(),
          const ListTile(leading: Icon(Icons.archive), title: Text('Archived')),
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
        child: const Icon(Icons.add_comment, color: Colors.black),
        onPressed: () {},
      ),
      bottomNavigationBar: const BottomNav(),
    );
    
  }
}
