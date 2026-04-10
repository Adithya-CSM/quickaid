import 'package:hive/hive.dart';

part 'user_profile.g.dart';

@HiveType(typeId: 0)
class UserProfile extends HiveObject {
  @HiveField(0)
  String fullName;

  @HiveField(1)
  int age;

  @HiveField(2)
  String bloodGroup;

  @HiveField(3)
  String knownAllergies;

  @HiveField(4)
  String medicalConditions;

  @HiveField(5)
  String emergencyContact;

  @HiveField(6)
  String email;

  @HiveField(7)
  String passwordHash;

  UserProfile({
    this.fullName = '',
    this.age = 0,
    this.bloodGroup = '',
    this.knownAllergies = 'None specified',
    this.medicalConditions = 'None specified',
    this.emergencyContact = '112',
    this.email = '',
    this.passwordHash = '',
  });

  UserProfile copyWith({
    String? fullName,
    int? age,
    String? bloodGroup,
    String? knownAllergies,
    String? medicalConditions,
    String? emergencyContact,
    String? email,
    String? passwordHash,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      age: age ?? this.age,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      knownAllergies: knownAllergies ?? this.knownAllergies,
      medicalConditions: medicalConditions ?? this.medicalConditions,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      email: email ?? this.email,
      passwordHash: passwordHash ?? this.passwordHash,
    );
  }
}
