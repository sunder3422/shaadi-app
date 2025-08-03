import 'dart:collection';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:pahadishaadi/components/Registration/FirstRegform.dart';
import 'dart:convert';

import 'package:pahadishaadi/components/loginpage/Loginpage.dart';

class MyRegistration extends StatefulWidget {
  const MyRegistration({super.key});

  @override
  State<MyRegistration> createState() => _MyRegistrationState();
}

class _MyRegistrationState extends State<MyRegistration> {
  final _formKey = GlobalKey<FormState>();
  final _dobController = TextEditingController();
  final _firstnameController = TextEditingController();
  final _lastnameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _genderController = TextEditingController();
  final _passwordController = TextEditingController();
  final _heightController = TextEditingController();
  final _maritialController = TextEditingController();
  final _stateController = TextEditingController();
  final _cityController = TextEditingController();
  late Firstregform firstregform;
  dynamic requestBody;

  String? selectedGender;
  String? selectMaritialStatus;
  // Map<String, dynamic> jsonData= new HashMap();
  final List<String> genderOptions = ['Male', 'Female'];
  final List<String> maritalStatus = ["married", "Never Married"];
  DateTime? selectedDate;
  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
        _dobController.text = "${picked.toLocal()}".split(' ')[0]; // YYYY-MM-DD
      });
    }
  }

  void _registration() {
    if (_formKey.currentState!.validate()) {
      firstregform = new Firstregform(
          firstname: _firstnameController.text,
          lastname: _lastnameController.text,
          email: _emailController.text,
          phone: _phoneController.text,
          password: _passwordController.text,
          dateofbirth: _dobController.text,
          gender: selectedGender.toString(),
          height: _heightController.text,
          maritialstatus: selectMaritialStatus.toString(),
          state: _stateController.text,
          city: _cityController.text);

      final Map<String, dynamic> jsonData = firstregform.toJson();
      storeUser(jsonData);
      print(jsonData);
      // ✅ Form is valid — proceed with API call or next step
      // print("Form is valid. Email: ${_emailController.text}, Password: ${_passwordController.text}");
    } else {
      print("Form is invalid.");
    }

    // print(jsonEncode(firstregform.toJson.toString()));
    // requestBody =firstregform
    // print(requestBody);
  }

  Future<void> storeUser(Map<String, dynamic> jsonData) async {
    // if (!widget.username.isEmpty) {
    final response = await http.post(
      Uri.parse("http://localhost:8081/registeruser"),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(jsonData),
    );

    if (response.statusCode == 200) {
      print(response.statusCode);
      print(response.body);
    } else {
      // handle error
      // setState(() => isLoading = false);
      print('Failed to load users: ${response.statusCode}');
    }
    // } else {
    //   isLoading = true;
    //   print(isLoading.toString());
    // }
  }

  // void processRegestration() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
      child: Center(
        child: Form(
            key: _formKey,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 100,
                  backgroundColor: Colors.transparent,
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/mylog.png',
                      height: 200,
                      width: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const Text(
                  "Join Our Matrimonial Community",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                getHeadingText(context, "Personal Information"),
                const SizedBox(height: 20),
                informationFields(
                    context, "First Name *", _firstnameController),
                const SizedBox(height: 10),
                informationFields(context, "Last Name *", _lastnameController),
                const SizedBox(height: 10),
                informationFields(context, "Email *", _emailController),
                const SizedBox(height: 10),
                informationFields(context, "Pnone Number", _phoneController),
                const SizedBox(height: 10),
                informationFields(context, "Password *", _passwordController),
                const SizedBox(height: 10),
                informationFields(
                    context, "Confirm Password *", _passwordController),
                const SizedBox(height: 20),
                getHeadingText(context, "Basic Information"),
                const SizedBox(height: 20),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.8,
                  child: TextFormField(
                    controller: _dobController,
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: "Date of Birth",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      fillColor: Colors.grey[200],
                      filled: true,
                      suffixIcon: const Icon(Icons.calendar_today),
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? 'Select your DOB'
                        : null,
                    onTap: _pickDate,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.8,
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: "Gender *",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      fillColor: Colors.grey[200],
                      filled: true,
                    ),
                    value: selectedGender,
                    items: genderOptions.map((String gender) {
                      return DropdownMenuItem(
                        value: gender,
                        child: Text(gender),
                      );
                    }).toList(),
                    onChanged: (gendervalue) =>
                        setState(() => selectedGender = gendervalue),
                    validator: (gendervalue) =>
                        gendervalue == null ? 'Please select gender' : null,
                  ),
                ),
                const SizedBox(height: 10),
                informationFields(context, "Height In CM", _heightController),
                const SizedBox(height: 10),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.8,
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: "Maritial Status",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      fillColor: Colors.grey[200],
                      filled: true,
                    ),
                    value: selectMaritialStatus,
                    items: maritalStatus.map((String gender) {
                      return DropdownMenuItem(
                        value: gender,
                        child: Text(gender),
                      );
                    }).toList(),
                    onChanged: (value) =>
                        setState(() => selectMaritialStatus = value),
                    validator: (value) =>
                        value == null ? 'Please select Marital Status' : null,
                  ),
                ),
                const SizedBox(height: 20),
                informationFields(context, "State *", _stateController),
                const SizedBox(height: 20),
                informationFields(context, "City *", _cityController),
                const SizedBox(height: 20),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.8,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 208, 57, 57),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: _registration,
                    child: const Text('Register'),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.8,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already a user?"),
                      TextButton(
                        onPressed: () => {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Loginpage(),
                            ),
                          ),
                        },
                        style: ButtonStyle(
                          overlayColor:
                              MaterialStateProperty.all(Colors.transparent),
                          foregroundColor: MaterialStateProperty.all(
                              Theme.of(context).colorScheme.primary),
                          textStyle:
                              MaterialStateProperty.resolveWith<TextStyle>(
                                  (states) {
                            if (states.contains(MaterialState.hovered)) {
                              return const TextStyle(
                                  decoration: TextDecoration.underline);
                            }
                            return const TextStyle(
                                decoration: TextDecoration.none);
                          }),
                        ),
                        child: const Text("Login"),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("May you find love"),
                    SizedBox(width: 5),
                    Icon(
                      Icons.favorite,
                      color: Color.fromARGB(255, 208, 57, 57),
                    )
                  ],
                ),
                const SizedBox(height: 20),
              ],
            )),
      ),
    ));
  }
}

Widget informationFields(BuildContext context, String labelTextform,
    TextEditingController passedController) {
  return SizedBox(
    width: MediaQuery.of(context).size.width * 0.8,
    child: TextFormField(
      controller: passedController,
      decoration: InputDecoration(
        labelText: labelTextform,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        fillColor: Colors.grey[200],
        filled: true,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Required';
        }
        return null;
      },
    ),
  );
}

Widget getHeadingText(BuildContext context, String heading) {
  return SizedBox(
    width: MediaQuery.of(context).size.width * 0.8,
    child: Align(
      alignment: Alignment.centerLeft,
      child: Text(
        heading,
        textAlign: TextAlign.left,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
  );
}
