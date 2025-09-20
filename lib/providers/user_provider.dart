import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:talksy/models/app_user/app_user.dart';

final appUserProvider = NotifierProvider<AppUserNotifier, AppUser?>(() {
  return AppUserNotifier();
});

class AppUserNotifier extends Notifier<AppUser?> {
  @override
  AppUser? build() {
    listenSelf((prev, next) {
      // Whenever user state is updated, save it to shared preferences
      if (next != null) {
        // ref.read(sharedPreferencesProvider).saveUser(next);
      }
    });
    // Initial state is null, user not logged in
    return null;
  }

  void setUser(AppUser? user) {
    state = user;
  }

  void resetUser() => state = null;

  void overrideUser(AppUser? user) {
    state = user;
  }
}
