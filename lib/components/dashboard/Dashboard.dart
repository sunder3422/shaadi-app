import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:pahadishaadi/components/dummyprofile/Dummyprofile.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Dashboard extends StatefulWidget {
  final String username;
  const Dashboard({required this.username});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  // user = null;
  dynamic user;
  List<dynamic> allusers = List.empty();
  bool isLoading = true;
  Axis _scrollDirection = Axis.horizontal;
  void _toggleAxis(String direction) {
    setState(() {
      _scrollDirection =
          direction == 'horizontal' ? Axis.horizontal : Axis.vertical;
    });
  }

  @override
  void initState() {
    super.initState();
    print(widget.username);
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    // if (!widget.username.isEmpty) {
    print("inside");
    final response =
        await http.get(Uri.parse("http://localhost:8081/getallusers"));

    if (response.statusCode == 200) {
      print(response.statusCode);
      setState(() {
        allusers = json.decode(response.body);
        print(allusers);
        isLoading = false;
      });
    } else {
      // handle error
      setState(() => isLoading = false);
      print('Failed to load users: ${response.statusCode}');
    }
    // } else {
    //   isLoading = true;
    //   print(isLoading.toString());
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Text(widget.username),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: () => _toggleAxis('horizontal'),
                      icon: Icon(Icons.align_horizontal_left_sharp),
                      tooltip: "Horizontal",
                    ),
                    SizedBox(width: 10),
                    IconButton(
                      onPressed: () => _toggleAxis('vertical'),
                      icon: Icon(Icons.align_vertical_bottom_outlined),
                      tooltip: "Vertical",
                    ),
                    SizedBox(width: 10),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.filter_alt),
                      tooltip: "Filter",
                    ),
                  ],
                ),
                CarouselSlider(
                  options: CarouselOptions(
                    scrollDirection: _scrollDirection,
                    height: MediaQuery.of(context).size.height * 0.6,

                    // autoPlay: true,
                    enlargeCenterPage: true,
                    viewportFraction: 0.9,

                    aspectRatio: 10 / 6,
                    initialPage: 0,
                  ),
                  items: allusers.map((user) {
                    return user['userData']['userId'] != null
                        ? buildUsers(context, user['userData']['userId'])
                        : buildUsers(context, "Nouserid");
                  }).toList(),
                  // items: [
                  //   buildUsers(context, user['userId']),
                  //   buildUsers(context, "User 2"),
                  //   buildUsers(context, "User 3"),
                  // ],
                ),
                SizedBox(height: 20),
                Text(_scrollDirection == Axis.horizontal
                    ? "Swipe right to see next profiles"
                    : "Scroll up to see next profiles"),
                SizedBox(height: 20),
              ],
            ),
    );
  }
}

Widget buildUsers(BuildContext context, String name) {
  return GestureDetector(
    onTap: () => {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DummyProfile(key: Key(name)),
        ),
      ),
    },
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.8,
        decoration: BoxDecoration(
          color: Colors.blue[100],
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: AssetImage(
                'assets/images/mylog.png'), // Change to your image path
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
                const Color.fromARGB(255, 241, 243, 244).withOpacity(0.15),
                BlendMode.dstATop),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(name,
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ],
              ),
              Row(
                children: [
                  Text("Software Engineer",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white)),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 208, 57, 57),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.watch_later),
                    label: const Text('Later'),
                  ),
                  FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.list_alt_outlined),
                    label: const Text('Shortlist'),
                  ),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 208, 57, 57),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.interests_rounded),
                    label: const Text('Connect'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
