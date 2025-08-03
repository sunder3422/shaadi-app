import 'package:flutter/material.dart';
import 'package:pahadishaadi/components/chats/mychats/InboxChat.dart';
import 'package:pahadishaadi/components/chats/recived/ReceivedRequest.dart';
import 'package:pahadishaadi/components/chats/requestsent/SentRequest.dart';
import 'package:pahadishaadi/components/chats/shortlisted/Shortlisted.dart';

class MyChats extends StatefulWidget {
  const MyChats({super.key});

  @override
  State<MyChats> createState() => _MyChatsState();
}

class _MyChatsState extends State<MyChats> {
  // int _selectedIndex = 0;
  // final List<Widget> _pages = [SentRequest(), SentRequest()];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.chat), text: 'Chats'),
              Tab(icon: Icon(Icons.send_to_mobile_rounded), text: 'Sent'),
              Tab(icon: Icon(Icons.receipt), text: 'Received'),
              Tab(icon: Icon(Icons.star), text: 'Shortlisted'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            InboxChat(),
            SentRequest(),
            RequestReceived(),
            Shortlisted(),
          ],
        ),
      ),
    );
  }
}
