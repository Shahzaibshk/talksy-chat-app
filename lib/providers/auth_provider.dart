import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:talksy/models/app_user/app_user.dart';
import 'package:talksy/providers/core/alert_provider.dart';
import 'package:talksy/providers/core/shared_preferences_provider.dart';
import 'package:talksy/providers/router_provider.dart';
import 'package:talksy/providers/user_provider.dart';
import 'package:talksy/repositories/auth_repository.dart';
import 'package:talksy/repositories/user_repository.dart';
import 'package:talksy/utils/logging_extensions.dart';

final authProvider = NotifierProvider<AuthProvider, AsyncValue<AppUser?>>(
  AuthProvider.new,
);

class AuthProvider extends Notifier<AsyncValue<AppUser?>> {
  @override
  build() => AsyncValue.data(null);

  Future<AppUser?> signupWithEmailAndPassword(
    String name,
    String email,
    String password,
  ) async {
    state = const AsyncValue.loading();

    try {
      final user = await ref
          .read(authRepositoryProvider)
          .signUpWithEmailAndPassword(name, email, password);
      if (user == null) return null;

      ref.read(routerProvider).navigateBasedAuthStatus();

      state = AsyncValue.data(user);
      return user;
    } catch (e) {
      ref.showExceptionSheet(e);
      return null;
    } finally {
      state = const AsyncValue.data(null);
    }
  }

  Future<AppUser?> signinWithEmailAndPassword(
    String email,
    String password,
  ) async {
    state = const AsyncValue.loading();

    try {
      final user = await ref
          .read(authRepositoryProvider)
          .signInWithEmailAndPassword(email, password);
      if (user == null) return null;

      ref.read(routerProvider).navigateBasedAuthStatus();

      state = AsyncValue.data(user);
      return user;
    } catch (e) {
      ref.showExceptionSheet(e);
      return null;
    } finally {
      state = const AsyncValue.data(null);
    }
  }

  Future<AppUser?> signInWithGoogle() async {
    state = const AsyncValue.loading();

    try {
      final user = await ref.read(authRepositoryProvider).signInWithGoogle();

      if (user == null) throw Exception('Google sign-in failed');

      ref.read(routerProvider).navigateBasedAuthStatus();

      state = AsyncValue.data(user);
      return user;
    } catch (e) {
      e.toString().log('signInWithGoogle error');
      ref.showExceptionSheet(e);
      return null;
    } finally {
      state = const AsyncValue.data(null);
    }
  }

  // Future<AppUser?> signInWithApple() async {
  //   state = const AsyncValue.loading();

  //   try {
  //     final user = await ref.read(authRepositoryProvider).signInWithApple();
  //     if (user == null) return null;

  //     ref.read(routerProvider).navigateBasedAuthStatus();

  //     state = AsyncValue.data(user);
  //     return user;
  //   } catch (e) {
  //     ref.showExceptionSheet(e);
  //     return null;
  //   } finally {
  //     state = const AsyncValue.data(null);
  //   }
  // }

  // get forget passowrd from auth_repository.dart
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await ref.read(authRepositoryProvider).resetPassword(email);
    } catch (e) {
      e.toString().log('sendPasswordResetEmail error');
    }
  }

  Future<AppUser?> getUser() async {
    final userid = ref.read(authRepositoryProvider).loggedInUserId;
    if (userid == null) {
      state = const AsyncValue.data(null);
      return null;
    }
    try {
      state = const AsyncValue.loading();

      // Locally Saved User For Faster Startup time
      // final savedUser = ref.read(sharedPreferencesProvider).getUser(userid);

      final user = await ref.read(userRepositoryProvider).getCurrentUser();
      user?.toString().log('getUser');
      _syncRemoteAndLocalUser(userid);

      state = AsyncValue.data(user);
      if (user == null) return null;
      return user;
    } catch (e, s) {
      // In case of error, remove user from local storage
      ref.read(sharedPreferencesProvider).removeUser(userid);
      e.toString().log('getUser error');
      state = AsyncValue.error(e, s);
      return null;
    }
  }

  void _syncRemoteAndLocalUser(String userid) async {
    final remoteUser = await ref.read(userRepositoryProvider).getUser(userid);
    // User is deleted from the database
    if (remoteUser == null) {
      ref.read(sharedPreferencesProvider).removeUser(userid);
      logout();
      return;
    }

    // Save user to local storage
    ref.read(sharedPreferencesProvider).saveUser(remoteUser);
    ref.read(appUserProvider.notifier).setUser(remoteUser);
  }

  Future<void> logout() async {
    try {
      state = const AsyncValue.loading();
      final userid = ref.read(appUserProvider)?.userId;
      userid.toString().log('userid === logout');

      await ref.read(authRepositoryProvider).logout();
      ref.read(sharedPreferencesProvider).removeUser(userid!);
      ref.read(appUserProvider.notifier).overrideUser(null);
      ref.read(routerProvider).navigateBasedAuthStatus();
      state = AsyncValue.data(null);
    } catch (e, s) {
      state = AsyncValue.error(e, s);
    }
  }

  Future<void> deleteAccount() async {
    try {
      state = const AsyncValue.loading();
      final userid = ref.read(authRepositoryProvider).loggedInUserId;
      if (userid == null) throw Exception('No user is currently signed in');

      await ref.read(authRepositoryProvider).deleteAccount();

      // Clear local storage
      ref.read(sharedPreferencesProvider).removeUser(userid);

      // Clear app user state
      ref.read(appUserProvider.notifier).resetUser();

      // Navigate back to auth flow
      ref.read(routerProvider).navigateBasedAuthStatus();

      state = const AsyncValue.data(null);
      'Account successfully deleted for user: $userid'.log('deleteAccount');
    } catch (e, s) {
      e.toString().log('error');
      state = AsyncValue.error(e, s);
      ref.showExceptionSheet(e);
    }
  }
}
