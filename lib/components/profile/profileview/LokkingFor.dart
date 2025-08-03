import 'package:flutter/material.dart';

Widget Lookingfor(BuildContext context) {
  return Container(
    width: MediaQuery.of(context).size.width * 0.8,
    child: Card(
      elevation: 2,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'What I\'m Looking For',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Column(
              children: [
                reqiredDet("Age:", "26-30 years"),
                SizedBox(width: 10),
                reqiredDet("Height:", "5.2ft and above"),
                SizedBox(width: 10),
                reqiredDet("Education:", "Post Graduate"),
                SizedBox(width: 10),
                reqiredDet("Location:", "Any major city in India"),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

Widget reqiredDet(String heading, String value) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        heading,
        style: TextStyle(color: Colors.grey),
      ),
      Text(value),
    ],
  );
}
