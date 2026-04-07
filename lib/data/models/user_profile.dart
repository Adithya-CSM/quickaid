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

  UserProfile({
    this.fullName = '',
    this.age = 0,
    this.bloodGroup = '',
    this.knownAllergies = 'None specified',
    this.medicalConditions = 'None specified',
    this.emergencyContact = '112',
  });

  UserProfile copyWith({
    String? fullName,
    int? age,
    String? bloodGroup,
    String? knownAllergies,
    String? medicalConditions,
    String? emergencyContact,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      age: age ?? this.age,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      knownAllergies: knownAllergies ?? this.knownAllergies,
      medicalConditions: medicalConditions ?? this.medicalConditions,
      emergencyContact: emergencyContact ?? this.emergencyContact,
    );
  }
}
