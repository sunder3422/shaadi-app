import 'package:flutter/material.dart';
import 'package:pahadishaadi/components/profile/profileview/AboutMe.dart';
import 'package:pahadishaadi/components/profile/profileview/Family.dart';
import 'package:pahadishaadi/components/profile/profileview/LokkingFor.dart';
import 'package:pahadishaadi/components/profile/profileview/MyDetails.dart';
import 'package:pahadishaadi/components/profile/profileview/Quickinfo.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  int currentIndex = 0;
  final PageController _pageController = PageController();
  List<Container> cards = [
    Container(
      alignment: Alignment.center,
      child: const Text('1'),
      decoration: BoxDecoration(
        color: Colors.blue[100],
        borderRadius: BorderRadius.circular(10),
      ),
    ),
    Container(
      alignment: Alignment.center,
      child: const Text('2'),
      decoration: BoxDecoration(
        color: Colors.red[100],
        borderRadius: BorderRadius.circular(10),
      ),
    ),
    Container(
      alignment: Alignment.center,
      child: const Text('3'),
      decoration: BoxDecoration(
        color: Colors.purple[100],
        borderRadius: BorderRadius.circular(10),
      ),
    )
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.6,
                width: MediaQuery.of(context).size.width * 0.8,
                child: PageView.builder(
                  itemCount: cards.length,
                  controller: _pageController,
                  itemBuilder: (context, index) {
                    return Container(
                        margin: EdgeInsets.all(5), child: cards[index]);
                  },
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                ),
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(cards.length, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      currentIndex = index;
                    });
                    _pageController.jumpToPage(index);
                  },
                  child: Container(
                    margin: EdgeInsets.all(5),
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: currentIndex == index
                            ? Colors.blue
                            : Colors.transparent,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: cards[index],
                  ),
                );
              }),
            ),
            SizedBox(height: 20),
            Container(
              width: MediaQuery.of(context).size.width * 0.8,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      maximumSize:
                          Size(MediaQuery.of(context).size.width * 0.6, 50),
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(color: Colors.grey[400]!, width: 1.5),
                      ),
                    ),
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.favorite_border, color: Colors.red[700]),
                        const Text("Like"),
                      ],
                    ),
                  ),
                  Container(
                    child: Icon(
                      Icons.chat_bubble_outline,
                      color: Colors.blue[700],
                    ),
                  ),
                  Container(
                    child: Icon(
                      Icons.share,
                      color: Colors.blue[700],
                    ),
                  ),
                ],
              ),
            ),
            MyDetails(context),
            SizedBox(height: 20),
            SizedBox(height: 20),
            AboutMe(context, ""),
            SizedBox(height: 20),
            QuickInfo(context),
            SizedBox(height: 20),
            Lookingfor(context),
            SizedBox(height: 20),
            Family(context),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
