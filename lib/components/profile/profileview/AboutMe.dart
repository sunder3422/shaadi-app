import 'package:flutter/material.dart';

Widget AboutMe(BuildContext context, String aboutText) {
  aboutText =
      "A creative and driven professional with a passion for innovation and meaningful connections. I enjoy traveling, reading, and exploring new cuisines. I believe in maintaining a balance between career growth and personal relationships.";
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
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'About Me',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              aboutText,
              style: TextStyle(fontSize: 12),
              // textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ),
  );
}
