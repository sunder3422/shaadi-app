class Firstregform {
  String firstname;
  String lastname;
  String email;
  String phone;
  String password;
  String dateofbirth;
  String gender;
  String height;
  String maritialstatus;
  String state;
  String city;

  Firstregform({
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.phone,
    required this.password,
    required this.dateofbirth,
    required this.gender,
    required this.height,
    required this.maritialstatus,
    required this.state,
    required this.city,
  });

  factory Firstregform.fromJson(Map<String, dynamic> json) {
    return Firstregform(
      firstname: json['firstname'],
      lastname: json['lastname'],
      email: json['email'],
      phone: json['phone'],
      password: json['password'],
      dateofbirth: json['dateofbirth'],
      gender: json['gender'],
      height: json['height'],
      maritialstatus: json['maritialstatus'],
      state: json['state'],
      city: json['city'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstname': firstname,
      'lastname': lastname,
      'email': email,
      'phone': phone,
      'password': password,
      'dateofbirth': dateofbirth,
      'gender': gender,
      'height': height,
      'maritialstatus': maritialstatus,
      'state': state,
      'city': city,
    };
  }
}
