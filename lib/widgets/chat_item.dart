import 'package:flutter/material.dart';
import '../models/chat.dart';

class ChatItem extends StatelessWidget {
  final Chat chat;
  const ChatItem({super.key, required this.chat});
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 28,
        backgroundImage: AssetImage(chat.image),
      ),

      title: Text(
        chat.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),

      subtitle: Text(
        chat.message,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: Color(0xff8696a0), fontSize: 13),
      ),

      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            chat.time,
            style: const TextStyle(color: Colors.green, fontSize: 10),
          ),

          if (chat.unread > 0)
            CircleAvatar(
              radius: 10,
              backgroundColor: Colors.green,
              child: Text(
                '${chat.unread}',
                style: const TextStyle(color: Colors.black, fontSize: 10),
              ),
            ),
        ],
      ),
    );
  }
}
