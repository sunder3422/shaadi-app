import 'package:flutter/material.dart';

Widget ProfessionDropdown() {
  return _ProfessionDropdownWidget();
}

class _ProfessionDropdownWidget extends StatefulWidget {
  @override
  State<_ProfessionDropdownWidget> createState() =>
      _ProfessionDropdownWidgetState();
}

class _ProfessionDropdownWidgetState extends State<_ProfessionDropdownWidget> {
  final List<String> _professions = [
    'Software Engineer',
    'Doctor',
    'Teacher',
    'Designer',
    'Manager',
    'Other',
  ];
  String? _selectedProfession;

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      hint: Text('Select Profession'),
      value: _selectedProfession,
      items: _professions.map((profession) {
        return DropdownMenuItem<String>(
          value: profession,
          child: Text(profession),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedProfession = value;
        });
      },
    );
  }
}
