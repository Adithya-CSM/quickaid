import 'dart:convert';
import 'package:crypto/crypto.dart';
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

  bool hasAccount() {
    final profile = _box?.get(_profileKey);
    return profile != null && profile.email.isNotEmpty;
  }

  bool validateLogin(String email, String password) {
    final profile = _box?.get(_profileKey);
    if (profile == null) return false;
    return profile.email.toLowerCase() == email.toLowerCase() &&
        profile.passwordHash == _hash(password);
  }

  static String hashPassword(String password) => _hash(password);

  static String _hash(String input) {
    final bytes = utf8.encode(input);
    return sha256.convert(bytes).toString();
  }
}

