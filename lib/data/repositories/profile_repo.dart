import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_profile.dart';

const _profileBoxName = 'user_profile';
const _profileKey = 'profile';

class ProfileRepository {
  Box<UserProfile>? _box;

  Future<void> init() async {
    _box = await Hive.openBox<UserProfile>(_profileBoxName);
  }

  UserProfile getProfile() {
    return _box?.get(_profileKey) ?? UserProfile();
  }

  Future<void> saveProfile(UserProfile profile) async {
    await _box?.put(_profileKey, profile);
  }
}
