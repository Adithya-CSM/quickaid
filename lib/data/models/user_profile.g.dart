// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserProfileAdapter extends TypeAdapter<UserProfile> {
  @override
  final int typeId = 0;

  @override
  UserProfile read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserProfile(
      fullName: fields[0] as String,
      age: fields[1] as int,
      bloodGroup: fields[2] as String,
      knownAllergies: fields[3] as String,
      medicalConditions: fields[4] as String,
      emergencyContact: fields[5] as String,
      email: fields[6] == null ? '' : fields[6] as String,
      passwordHash: fields[7] == null ? '' : fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, UserProfile obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.fullName)
      ..writeByte(1)
      ..write(obj.age)
      ..writeByte(2)
      ..write(obj.bloodGroup)
      ..writeByte(3)
      ..write(obj.knownAllergies)
      ..writeByte(4)
      ..write(obj.medicalConditions)
      ..writeByte(5)
      ..write(obj.emergencyContact)
      ..writeByte(6)
      ..write(obj.email)
      ..writeByte(7)
      ..write(obj.passwordHash);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfileAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
