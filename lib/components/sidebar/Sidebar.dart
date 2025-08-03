import 'package:flutter/material.dart';

Widget Sidebar(BuildContext context, void Function(String) onNavigate) {
  return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        DrawerHeader(
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 208, 57, 57),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CircleAvatar(
                radius: 32,
                // backgroundImage: AssetImage(
                //     'assets/images/user_avatar.png'), // Replace with your asset or use NetworkImage
              ),
              SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Sunder Mehra',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    "online",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              IconButton(
                icon: Icon(Icons.edit, color: Colors.white),
                onPressed: () {
                  // Handle edit profile action
                },
              ),
            ],
          ),
        ),
        ListTile(
          leading: Icon(Icons.home),
          title: Text('Home'),
          onTap: () {
            Navigator.pop(context);
            onNavigate('home');
          },
        ),
        ListTile(
          leading: Icon(Icons.search),
          title: Text('Search'),
          onTap: () {
            Navigator.pop(context);
            onNavigate('search');
          },
        ),
        ListTile(
          leading: Icon(Icons.person),
          title: Text('Profile'),
          onTap: () {
            Navigator.pop(context);
            onNavigate('profile');
          },
        ),
        ListTile(
          leading: Icon(Icons.settings),
          title: Text('Inbox'),
          onTap: () {
            Navigator.pop(context);
            onNavigate('chats');
          },
        ),
        ListTile(
          leading: Icon(Icons.logout),
          title: Text('Logout'),
          onTap: () {
            Navigator.pop(context);
            onNavigate('logout');
          },
        ),
      ],
    ),
  );
}
