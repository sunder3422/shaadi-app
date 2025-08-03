import 'package:flutter/material.dart';

Widget MyDetails(BuildContext context) {
  return Container(
    width: MediaQuery.of(context).size.width * 0.8,
    child: Card(
      elevation: 2,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Sunder Mehra",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            userDetail(Icons.circle_sharp, Colors.green, "30 years old", 12.0),
            userDetail(
                Icons.location_on_sharp, Colors.grey, "Pune Maharashtra", 20.0),
            userDetail(
                Icons.badge_outlined, Colors.grey, "Software Engineer", 20.0),
            userDetail(
                Icons.school, Colors.grey, "MCA-Computer Applications", 20.0),
            SizedBox(height: 10),
            Row(
              children: [
                TextBox("Never Married"),
                SizedBox(width: 10),
                TextBox("Hindu"),
                SizedBox(width: 10),
                TextBox("Vegitarian"),
              ],
            )
          ],
        ),
      ),
    ),
  );
}

Widget userDetail(IconData icon, Color color, String text, double size) {
  return Row(
    // mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Icon(icon, color: color, size: size),
      SizedBox(width: 8), // spacing between icon and text
      Text(text, style: TextStyle(fontSize: 12)),
    ],
  );
}

Widget TextBox(String text) {
  return Container(
    padding: EdgeInsets.all(3),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey[400]!, width: 1.5),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(text, style: TextStyle(fontSize: 12)),
  );
}
