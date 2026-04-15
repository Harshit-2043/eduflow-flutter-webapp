import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/profile_local_service.dart';
import '../../domain/user_profile.dart';

final profileLocalServiceProvider = Provider<ProfileLocalService>((ref) {
  return ProfileLocalService();
});

final profileControllerProvider =
    AsyncNotifierProvider<ProfileController, UserProfile>(
      ProfileController.new,
    );

class ProfileController extends AsyncNotifier<UserProfile> {
  ProfileLocalService get _service => ref.read(profileLocalServiceProvider);

  @override
  Future<UserProfile> build() {
    return _service.loadProfile();
  }

  Future<void> saveProfile(UserProfile profile) async {
    final previous = state;
    state = AsyncData(profile);

    try {
      await _service.saveProfile(profile);
    } catch (_) {
      state = previous;
      rethrow;
    }
  }

  Future<void> reload() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_service.loadProfile);
  }
}
