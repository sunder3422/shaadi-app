import 'package:flutter/material.dart';

Widget InboxChat() {
  return Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('No chats available'),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              // Action to create a new chat
            },
            child: Text('Start a new chat'),
          ),
        ],
      ),
    ),
  );
}
