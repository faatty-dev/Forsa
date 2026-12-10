import 'package:forsa_plus/features/profile/profile/data/enums/gender.dart';

class PersonalInformationModel {
  String firstName;
  String lastName;
  int age;
  Gender gender;
  String phoneNumber;
  String email;

  PersonalInformationModel({
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.gender,
    required this.phoneNumber,
    required this.email,
  });

  @override
  String toString() {
    return 'PersonalInformationModel(firstName: $firstName, lastName: $lastName, age: $age, gender: $gender, phoneNumber: $phoneNumber, email: $email)';
  }
}
