import 'package:flutter/material.dart';

Widget Family(BuildContext context) {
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
              'Family Details',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Column(
              children: [
                reqiredDet("Father:", "Businessman"),
                SizedBox(width: 10),
                reqiredDet("Mother:", "Housewife"),
                SizedBox(width: 10),
                reqiredDet("Siblings:", "2 Sisters, 1 Brother"),
                SizedBox(width: 10),
                reqiredDet("FamilyType:", "Nuclear"),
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
