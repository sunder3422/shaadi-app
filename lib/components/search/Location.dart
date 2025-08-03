import 'package:flutter/material.dart';
// import 'package:dropdown_search/dropdown_search.dart';

class LocationDropdown extends StatefulWidget {
  @override
  State<LocationDropdown> createState() => _LocationDropdownState();
}

class _LocationDropdownState extends State<LocationDropdown> {
  final List<String> _locations = [
    'New York',
    'London',
    'Paris',
    'Tokyo',
    'Sydney'
  ];
  String? _selectedLocation;

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      hint: Text('Select Location'),
      value: _selectedLocation,
      items: _locations.map((location) {
        return DropdownMenuItem<String>(
          value: location,
          child: Text(location, style: TextStyle(fontSize: 14)),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedLocation = value;
        });
      },
    );
  }
}
