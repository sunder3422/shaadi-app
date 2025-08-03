import 'package:flutter/material.dart';

Widget Profilefound(List<Map<String, String>> profiles) {
  return ListView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: profiles.length,
    itemBuilder: (context, index) {
      final profile = profiles[index];
      return Card(
        margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        borderOnForeground: true,
        elevation: 4,
        color: Colors.white,
        surfaceTintColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8.0, 12, 8.0, 12.0),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  // backgroundImage: NetworkImage(profile['image'] ?? ''),
                ),
                SizedBox(width: 10),
                profileCart(
                  profile['name'] ?? 'Unknown',
                  profile['age'] ?? 'N/A',
                  profile['job'] ?? 'N/A',
                  profile['location'] ?? 'N/A',
                ),
              ],
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.favorite_border, color: Colors.grey),
            )
          ]),
        ),
      );
    },
  );
}

Widget profileCart(
    String name, String age, String profession, String location) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(name + "," + age,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w100)),
      SizedBox(height: 4),
      Row(
        children: [
          Icon(Icons.badge_outlined, size: 14),
          SizedBox(width: 4),
          Text(profession, style: TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
      SizedBox(height: 4),
      Row(
        children: [
          Icon(Icons.location_on_outlined, size: 14),
          SizedBox(width: 4),
          Text(location, style: TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    ],
  );
}
