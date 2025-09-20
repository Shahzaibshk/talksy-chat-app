import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talksy/models/app_user/app_user.dart';

import '../providers/core/shared_preferences_provider.dart';
import '../utils/logging_extensions.dart';
import 'user_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    sharedPreferences: ref.read(sharedPreferencesProvider).prefs,
    userRepository: ref.read(userRepositoryProvider),
  );
});

class AuthRepository {
  final SharedPreferences sharedPreferences;
  final UserRepository userRepository;

  AuthRepository({
    required this.sharedPreferences,
    required this.userRepository,
  });

  String? get loggedInUserId => sharedPreferences.getString('userid');
  final _auth = FirebaseAuth.instance;

  Future<AppUser?> signUpWithEmailAndPassword(
    String name,
    String email,
    String password,
  ) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;
    if (user == null) throw Exception('User is null');
    await user.sendEmailVerification();
    'Auth Account Created'.log('Auth_Provider->signup');
    'Verification email sent to ${user.email}'.log('Auth_Provider->signup');

    final createdUser = await userRepository.processAuthenticatedUser(
      user,
      name: name,
    );

    return createdUser;
  }

  Future<AppUser?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user == null) throw Exception('User is null');

      'User Logged In ${user.uid}'.log('Auth_Provider->login');

      final appUser = await userRepository.processAuthenticatedUser(user);

      return appUser;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<AppUser?> signInWithGoogle() async {
    //Sign In with Google
    //This will open the Google Sign-In page
    final googleSignin = await GoogleSignIn().signIn();
    if (googleSignin == null) {
      'Google Sign-In cancelled'.log();
      return null;
    }
    final googleAuth = await googleSignin.authentication;

    //Sign in using Google account
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    //Now sign in with Firebase

    final userCredential = await _auth.signInWithCredential(credential);
    final user = userCredential.user;
    if (user == null) throw Exception('User is null');

    final appUser = await userRepository.processAuthenticatedUser(user);

    return appUser;
  }

  // Future<AppUser?> signInWithApple() async {
  //   try {
  //     final appleResult = await SignInWithApple.getAppleIDCredential(
  //       scopes: AppleIDAuthorizationScopes.values,
  //     );

  //     final credential = OAuthProvider('apple.com').credential(
  //       accessToken: appleResult.authorizationCode,
  //       idToken: appleResult.identityToken,
  //     );
  //     final name =
  //         '${appleResult.givenName ?? ''} ${appleResult.familyName ?? ""}'
  //             .trim();
  //     final userCredential = await _auth.signInWithCredential(credential);
  //     final user = userCredential.user;

  //     if (user == null) throw Exception('User is null');
  //     user.updateDisplayName(name);

  //     final createdUser = await userRepository.processAuthenticatedUser(user);
  //     return createdUser;
  //   } catch (e) {
  //     'Error signing in with Apple: $e'.log('Auth_Provider->apple_signin');
  //   }
  //   return null;
  // }

  // write a function to forget password
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      'Password reset email sent to $email'.log(
        'Auth_Provider->forgot_password',
      );
    } catch (e) {
      'Error sending password reset email: $e'.log(
        'Auth_Provider->forgot_password',
      );
      throw Exception('Failed to send password reset email');
    }
  }

  Future<void> logout() async {
    try {
      'Starting logout process'.log();

      // Sign out from Google if it was used

      await GoogleSignIn().signOut();
      'Signed out from Google'.log();

      // Sign out from Firebase
      await _auth.signOut();

      'Signed out from Firebase'.log();
    } catch (e) {
      throw Exception('Logout failed: $e');
    }
  }

  Future<void> deleteAccount() async {
    final userid = sharedPreferences.getString('userid');
    if (userid == null) throw Exception('No user is currently signed in');
    // await userRepository.deleteUser(userid);
    logout();
  }
}
