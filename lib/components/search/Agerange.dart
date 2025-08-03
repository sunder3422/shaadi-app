import 'package:flutter/material.dart';

Widget Agerange(BuildContext context, RangeValues currentRangeValues,
    ValueChanged<RangeValues> onChanged) {
  return SliderTheme(
    data: SliderThemeData(
      overlayColor: const Color.fromARGB(255, 185, 180, 180)
          .withOpacity(0.24), // Set overlay color to red with opacity
    ),
    child: RangeSlider(
        values: currentRangeValues,
        min: 18,
        max: 60,
        divisions: 60,
        activeColor: Colors.grey,
        inactiveColor: Colors.grey,
        labels: RangeLabels(
          currentRangeValues.start.round().toString(),
          currentRangeValues.end.round().toString(),
        ),
        onChanged: onChanged),
  );
}
