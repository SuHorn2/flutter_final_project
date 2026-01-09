
import 'package:flutter/material.dart';
import 'chatscreen.dart';

class MessageListScreen extends StatelessWidget {
  const MessageListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> chatUsers = [
      {"name": "Hello, JANE", "message": "Hi there!"},
      {"name": "Kim", "message": "See you tomorrow."},
      {"name": "Lee", "message": "Okay, got it."},
      {"name": "Park", "message": "Let's meet at 5."},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        itemCount: chatUsers.length,
        itemBuilder: (context, index) {
          final user = chatUsers[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
              leading: const CircleAvatar(
                radius: 25,
                // Placeholder for profile picture
                backgroundColor: Colors.grey,
              ),
              title: Text(user['name']!),
              subtitle: Text(user['message']!),
              onTap: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChatScreen(
                      chatRoomId: 'local_chat_${user['name']}',
                      name: user['name']!,
                      imageUrl: '',
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
