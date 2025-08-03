class UserRequest {
  UserData userData;

  UserRequest({required this.userData});

  factory UserRequest.fromJson(Map<String, dynamic> json) =>
      UserRequest(userData: UserData.fromJson(json['userData']));

  Map<String, dynamic> toJson() => {
        'userData': userData.toJson(),
      };
}

//user data
class UserData {
  String userId;
  PersonalDetail personalDetail;
  ReligiousInfo religiousInfo;
  EducationInfo educationInfo;
  JobDetails jobDetails;
  LocationInfo locationInfo;
  FamilyInfo familyInfo;
  LifestyleInfo lifestyleInfo;
  PartnerPreferences partnerPreferences;
  AccountStatus accountStatus;

  UserData({
    required this.userId,
    required this.personalDetail,
    required this.religiousInfo,
    required this.educationInfo,
    required this.jobDetails,
    required this.locationInfo,
    required this.familyInfo,
    required this.lifestyleInfo,
    required this.partnerPreferences,
    required this.accountStatus,
  });

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
        userId: json['userId'],
        personalDetail: PersonalDetail.fromJson(json['personalDetail']),
        religiousInfo: ReligiousInfo.fromJson(json['religiousInfo']),
        educationInfo: EducationInfo.fromJson(json['educationInfo']),
        jobDetails: JobDetails.fromJson(json['jobDetails']),
        locationInfo: LocationInfo.fromJson(json['locationInfo']),
        familyInfo: FamilyInfo.fromJson(json['familyInfo']),
        lifestyleInfo: LifestyleInfo.fromJson(json['lifestyleInfo']),
        partnerPreferences:
            PartnerPreferences.fromJson(json['partnerPreferences']),
        accountStatus: AccountStatus.fromJson(json['accountStatus']),
      );

  Map<String, dynamic> toJson() => {
        'userId': userId,
        'personalDetail': personalDetail.toJson(),
        'religiousInfo': religiousInfo.toJson(),
        'educationInfo': educationInfo.toJson(),
        'jobDetails': jobDetails.toJson(),
        'locationInfo': locationInfo.toJson(),
        'familyInfo': familyInfo.toJson(),
        'lifestyleInfo': lifestyleInfo.toJson(),
        'partnerPreferences': partnerPreferences.toJson(),
        'accountStatus': accountStatus.toJson(),
      };
}

class PersonalDetail {
  String fullName,
      gender,
      dateOfBirth,
      maritalStatus,
      motherTongue,
      profileCreatedBy,
      email,
      phone,
      profilePictureUrl;
  int age, heightCm;

  PersonalDetail({
    required this.fullName,
    required this.gender,
    required this.dateOfBirth,
    required this.age,
    required this.heightCm,
    required this.maritalStatus,
    required this.motherTongue,
    required this.profileCreatedBy,
    required this.email,
    required this.phone,
    required this.profilePictureUrl,
  });

  factory PersonalDetail.fromJson(Map<String, dynamic> json) => PersonalDetail(
        fullName: json['fullName'],
        gender: json['gender'],
        dateOfBirth: json['dateOfBirth'],
        age: json['age'],
        heightCm: json['heightCm'],
        maritalStatus: json['maritalStatus'],
        motherTongue: json['motherTongue'],
        profileCreatedBy: json['profileCreatedBy'],
        email: json['email'],
        phone: json['phone'],
        profilePictureUrl: json['profilePictureUrl'],
      );

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'gender': gender,
        'dateOfBirth': dateOfBirth,
        'age': age,
        'heightCm': heightCm,
        'maritalStatus': maritalStatus,
        'motherTongue': motherTongue,
        'profileCreatedBy': profileCreatedBy,
        'email': email,
        'phone': phone,
        'profilePictureUrl': profilePictureUrl,
      };
}

class ReligiousInfo {
  String religion, caste, subCaste, gotra, rashi, manglik;

  ReligiousInfo({
    required this.religion,
    required this.caste,
    required this.subCaste,
    required this.gotra,
    required this.rashi,
    required this.manglik,
  });

  factory ReligiousInfo.fromJson(Map<String, dynamic> json) => ReligiousInfo(
        religion: json['religion'],
        caste: json['caste'],
        subCaste: json['subCaste'],
        gotra: json['gotra'],
        rashi: json['rashi'],
        manglik: json['manglik'],
      );

  Map<String, dynamic> toJson() => {
        'religion': religion,
        'caste': caste,
        'subCaste': subCaste,
        'gotra': gotra,
        'rashi': rashi,
        'manglik': manglik,
      };
}

class EducationInfo {
  String highestQualification, institutionName, yearOfPassing, fieldOfStudy;

  EducationInfo({
    required this.highestQualification,
    required this.institutionName,
    required this.yearOfPassing,
    required this.fieldOfStudy,
  });

  factory EducationInfo.fromJson(Map<String, dynamic> json) => EducationInfo(
        highestQualification: json['highestQualification'],
        institutionName: json['institutionName'],
        yearOfPassing: json['yearOfPassing'],
        fieldOfStudy: json['fieldOfStudy'],
      );

  Map<String, dynamic> toJson() => {
        'highestQualification': highestQualification,
        'institutionName': institutionName,
        'yearOfPassing': yearOfPassing,
        'fieldOfStudy': fieldOfStudy,
      };
}

class JobDetails {
  String companyName, companyType, annualIncome;

  JobDetails({
    required this.companyName,
    required this.companyType,
    required this.annualIncome,
  });

  factory JobDetails.fromJson(Map<String, dynamic> json) => JobDetails(
        companyName: json['companyName'],
        companyType: json['companyType'],
        annualIncome: json['annualIncome'],
      );

  Map<String, dynamic> toJson() => {
        'companyName': companyName,
        'companyType': companyType,
        'annualIncome': annualIncome,
      };
}

class LocationInfo {
  String country, state, city, pincode;

  LocationInfo({
    required this.country,
    required this.state,
    required this.city,
    required this.pincode,
  });

  factory LocationInfo.fromJson(Map<String, dynamic> json) => LocationInfo(
        country: json['country'],
        state: json['state'],
        city: json['city'],
        pincode: json['pincode'],
      );

  Map<String, dynamic> toJson() => {
        'country': country,
        'state': state,
        'city': city,
        'pincode': pincode,
      };
}

class FamilyInfo {
  String familyType,
      familyStatus,
      familyIncome,
      fatherOccupation,
      brotherCount,
      sisterCount,
      brotherMarriedCount,
      sisterMarriedCount,
      familyOrigin,
      familyLocation,
      familyValues;

  FamilyInfo({
    required this.familyType,
    required this.familyStatus,
    required this.familyIncome,
    required this.fatherOccupation,
    required this.brotherCount,
    required this.sisterCount,
    required this.brotherMarriedCount,
    required this.sisterMarriedCount,
    required this.familyOrigin,
    required this.familyLocation,
    required this.familyValues,
  });

  factory FamilyInfo.fromJson(Map<String, dynamic> json) => FamilyInfo(
        familyType: json['familyType'],
        familyStatus: json['familyStatus'],
        familyIncome: json['familyIncome'],
        fatherOccupation: json['fatherOccupation'],
        brotherCount: json['brotherCount'],
        sisterCount: json['sisterCount'],
        brotherMarriedCount: json['brotherMarriedCount'],
        sisterMarriedCount: json['sisterMarriedCount'],
        familyOrigin: json['familyOrigin'],
        familyLocation: json['familyLocation'],
        familyValues: json['familyValues'],
      );

  Map<String, dynamic> toJson() => {
        'familyType': familyType,
        'familyStatus': familyStatus,
        'familyIncome': familyIncome,
        'fatherOccupation': fatherOccupation,
        'brotherCount': brotherCount,
        'sisterCount': sisterCount,
        'brotherMarriedCount': brotherMarriedCount,
        'sisterMarriedCount': sisterMarriedCount,
        'familyOrigin': familyOrigin,
        'familyLocation': familyLocation,
        'familyValues': familyValues,
      };
}

class LifestyleInfo {
  String diet, smoking, drinking;
  List<String> hobbies;

  LifestyleInfo({
    required this.diet,
    required this.smoking,
    required this.drinking,
    required this.hobbies,
  });

  factory LifestyleInfo.fromJson(Map<String, dynamic> json) => LifestyleInfo(
        diet: json['diet'],
        smoking: json['smoking'],
        drinking: json['drinking'],
        hobbies: List<String>.from(json['hobbies']),
      );

  Map<String, dynamic> toJson() => {
        'diet': diet,
        'smoking': smoking,
        'drinking': drinking,
        'hobbies': hobbies,
      };
}

class PartnerPreferences {
  String ageFrom, ageTo, heightFrom, heightTo, religion, maritalStatus;
  List<String> locationPreferences;

  PartnerPreferences({
    required this.ageFrom,
    required this.ageTo,
    required this.heightFrom,
    required this.heightTo,
    required this.religion,
    required this.maritalStatus,
    required this.locationPreferences,
  });

  factory PartnerPreferences.fromJson(Map<String, dynamic> json) =>
      PartnerPreferences(
        ageFrom: json['ageFrom'],
        ageTo: json['ageTo'],
        heightFrom: json['heightFrom'],
        heightTo: json['heightTo'],
        religion: json['religion'],
        maritalStatus: json['maritalStatus'],
        locationPreferences: List<String>.from(json['locationPreferences']),
      );

  Map<String, dynamic> toJson() => {
        'ageFrom': ageFrom,
        'ageTo': ageTo,
        'heightFrom': heightFrom,
        'heightTo': heightTo,
        'religion': religion,
        'maritalStatus': maritalStatus,
        'locationPreferences': locationPreferences,
      };
}

class AccountStatus {
  bool isActive, isPremium, isVerified;
  String lastLoginDate;

  AccountStatus({
    required this.isActive,
    required this.isPremium,
    required this.isVerified,
    required this.lastLoginDate,
  });

  factory AccountStatus.fromJson(Map<String, dynamic> json) => AccountStatus(
        isActive: json['isActive'],
        isPremium: json['isPremium'],
        isVerified: json['isVerified'],
        lastLoginDate: json['lastLoginDate'],
      );

  Map<String, dynamic> toJson() => {
        'isActive': isActive,
        'isPremium': isPremium,
        'isVerified': isVerified,
        'lastLoginDate': lastLoginDate,
      };
}
