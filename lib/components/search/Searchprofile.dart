import 'package:flutter/material.dart';
import 'package:pahadishaadi/components/search/Agerange.dart';
import 'package:pahadishaadi/components/search/Location.dart';
import 'package:pahadishaadi/components/search/Profession.dart';
import 'package:pahadishaadi/components/search/Searchbar.dart';
import 'package:pahadishaadi/components/search/profilesfound.dart';

class Searchprofile extends StatefulWidget {
  const Searchprofile({Key? key}) : super(key: key);

  @override
  State<Searchprofile> createState() => _SearchprofileState();
}

class _SearchprofileState extends State<Searchprofile> {
  RangeValues _currentRangeValues = RangeValues(18, 30);
  void _ageSelectionChanged(RangeValues values) {
    setState(() {
      _currentRangeValues = values;
    });
  }

  List<Map<String, String>> searchValues = [
    {
      "name": "John Doe",
      "age": "30",
      "location": "New York",
      "job": "Software Engineer"
    },
    {
      "name": "Jane Smith",
      "age": "28",
      "location": "Los Angeles",
      "job": "Data Scientist"
    },
    {
      "name": "Alice Johnson",
      "age": "32",
      "location": "Chicago",
      "job": "Product Manager"
    },
    {
      "name": "Bob Brown",
      "age": "26",
      "location": "Houston",
      "job": "Graphic Designer"
    },
    {
      "name": "Charlie White",
      "age": "29",
      "location": "Phoenix",
      "job": "Web Developer"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Container(
              width: screenWidth * 0.95,
              constraints: BoxConstraints(
                maxWidth: 500,
              ),
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    child: Searchbar(),
                  ),
                  SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8.0, 0, 0, 0),
                          child: Text("Age Range: 18-60",
                              style: TextStyle(height: 1.0)),
                        ),
                        SizedBox(height: 10),
                        Agerange(context, _currentRangeValues, (values) {
                          setState(() {
                            _currentRangeValues = values;
                          });
                        }),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Container(
                                child: LocationDropdown(),
                              ),
                            ),
                            SizedBox(width: 10),
                            Flexible(
                              child: Container(
                                child: ProfessionDropdown(),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Color.fromARGB(255, 208, 57, 57),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 30, vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: () {},
                            child: const Text('Apply filters'),
                          ),
                        ),
                        SizedBox(height: 20),
                        Container(
                          constraints: BoxConstraints(
                            maxHeight: screenHeight * 0.5,
                          ),
                          width: double.infinity,
                          child: SingleChildScrollView(
                            child: Profilefound(searchValues),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
