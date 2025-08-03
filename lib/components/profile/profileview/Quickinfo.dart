import 'package:flutter/material.dart';

Widget QuickInfo(BuildContext context) {
  return Container(
    width: MediaQuery.of(context).size.width * 0.8,
    child: Card(
      elevation: 2,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      // margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Quick Info",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      QuickInfoTile("Height", "5'5\" (165 cm)"),
                      SizedBox(height: 16),
                      QuickInfoTile("Diet", "Vegetarian"),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      QuickInfoTile("Income", "₹15-20 LPA"),
                      SizedBox(height: 16),
                      QuickInfoTile("Drinking", "Socially"),
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    ),
  );
}

Widget QuickInfoTile(String title, String value) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: TextStyle(color: Colors.grey[600], fontSize: 13),
      ),
      const SizedBox(height: 4),
      Text(
        value,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
    ],
  );
}
