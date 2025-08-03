import 'package:flutter/material.dart';
import 'package:pahadishaadi/components/chats/Chats.dart';
import 'package:pahadishaadi/components/dashboard/Dashboard.dart';
import 'package:pahadishaadi/components/loginpage/Loginpage.dart';
import 'package:pahadishaadi/components/profile/profileview/ProfileView.dart';
import 'package:pahadishaadi/components/search/Searchprofile.dart';
import 'package:pahadishaadi/components/sidebar/Sidebar.dart';

class Home extends StatefulWidget {
  const Home({required this.username});
  final String username;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    String title = "Home";
    Color bottomIconColor = Color.fromARGB(255, 208, 57, 57);
    List<String> appBarTitles = [
      "Discover",
      "Search",
      "Profile",
      "Chats",
      "Logout"
    ];

    final List<Widget> _pages = [
      // Home page content
      Dashboard(username: widget.username),
      // Search page
      Searchprofile(),
      // Profile page
      ProfileView(),

      MyChats(),
      Loginpage(),
    ];

    return Scaffold(
      drawer: Sidebar(context, (route) {
        setState(() {
          switch (route) {
            case 'home':
              _selectedIndex = 0;
              break;
            case 'search':
              _selectedIndex = 1;
              break;
            case 'profile':
              _selectedIndex = 2;
              break;
            case 'chats':
              _selectedIndex = 3;
              break;
            case 'logout':
              _selectedIndex = 4;
            default:
              _selectedIndex = 0;
          }
        });
      }),
      appBar: _selectedIndex == 4
          ? null
          : AppBar(
              title: Text(appBarTitles[_selectedIndex]),
              backgroundColor: Colors.transparent,
              iconTheme: IconThemeData(color: Color.fromARGB(255, 208, 57, 57)),
              leading: Builder(
                builder: (context) => IconButton(
                  icon: Icon(Icons.menu),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                ),
              ),
              elevation: 2,
              actions: _selectedIndex == 2
                  ? [
                      TextButton.icon(
                        onPressed: () {},
                        icon: Icon(Icons.edit_square),
                        label: Text("Edit"),
                      ),
                      SizedBox(width: 8),
                    ]
                  : [],
            ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: _selectedIndex == 4
          ? null
          : BottomNavigationBar(
              selectedLabelStyle: TextStyle(fontSize: 14, color: Colors.blue),
              type: BottomNavigationBarType.fixed,
              elevation: 4.0,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(
                      _selectedIndex == 0
                          ? Icons.home_filled
                          : Icons.home_outlined,
                      color: bottomIconColor),
                  label: 'Discover',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                      _selectedIndex == 1
                          ? Icons.search
                          : Icons.search_outlined,
                      color: bottomIconColor),
                  label: 'Search',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    _selectedIndex == 2 ? Icons.person : Icons.person_outline,
                    color: bottomIconColor,
                  ),
                  label: 'Profile',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    _selectedIndex == 4
                        ? Icons.forward_to_inbox_rounded
                        : Icons.forward_to_inbox_outlined,
                    color: bottomIconColor,
                  ),
                  label: 'Inbox',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    _selectedIndex == 3 ? Icons.logout : Icons.logout_outlined,
                    color: bottomIconColor,
                  ),
                  label: 'Logout',
                ),
              ],
              currentIndex: _selectedIndex,
              onTap: (index) {
                setState(() {
                  _selectedIndex = index;
                });
                setState(() {
                  title = appBarTitles[_selectedIndex];
                });
              },
            ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     // Increment the counter or perform an action
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       const SnackBar(content: Text('Increment button pressed')),
      //     );
      //   },
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}
