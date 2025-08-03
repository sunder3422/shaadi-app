import 'package:flutter/material.dart';

Widget Searchbar() {
  return SizedBox(
    child: TextFormField(
      decoration: InputDecoration(
          hintText: 'Search',
          // labelText: 'password',
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none
              // Adjust the value for more/less roundness
              ),
          fillColor: Colors.grey[200],
          filled: true,
          prefixIcon: Icon(Icons.search)),
    ),
  );
}
