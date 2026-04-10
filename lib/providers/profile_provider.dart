import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/user_profile.dart';
import '../data/repositories/profile_repo.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository();
});

class ProfileNotifier extends StateNotifier<UserProfile> {
  final ProfileRepository _repo;

  ProfileNotifier(this._repo) : super(UserProfile()) {
    _load();
  }

  void _load() {
    state = _repo.getProfile();
  }

  void reload() {
    state = _repo.getProfile();
  }

  Future<void> updateProfile(UserProfile profile) async {
    await _repo.saveProfile(profile);
    state = profile;
  }
}

final profileProvider = StateNotifierProvider<ProfileNotifier, UserProfile>((ref) {
  final repo = ref.watch(profileRepositoryProvider);
  return ProfileNotifier(repo);
});
