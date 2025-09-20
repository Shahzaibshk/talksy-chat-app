import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:talksy/models/app_user/app_user.dart';

import '../utils/constants.dart';
import '../utils/logging_extensions.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository();
});

class UserRepository {
  UserRepository();

  final firestore = FirebaseFirestore.instance;

  DocumentReference<AppUser?> _userRef(String uid) {
    final ref = firestore.collection('users').doc(uid);
    //
    return ref.withConverter(
      fromFirestore: (e, _) {
        if (e.data() == null) return null;
        return AppUser.fromJson(e.data()!);
      },
      toFirestore: (e, _) {
        final data = {...e?.toJson() ?? {}};
        return {
          ...data,
          'createdAt': FieldValue.serverTimestamp(),
          if (e?.name != null) 'keywords': generateBigram(e!.name),
        };
      },
    );
  }

  // Future<AppUser?> getUser(String userid) async {
  //   await Future.delayed(const Duration(seconds: 1));
  //   final userString = sharedPreferences.getString(userid);
  //   if (userString == null) throw Exception('User not found');
  //   final userJson = jsonDecode(userString);
  //   final user = AppUser.fromJson(userJson);
  //   return user;
  // }

  // get current user from Firestore
  Future<AppUser?> getCurrentUser() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return null;
    final userDoc = await _userRef(user.uid).get();

    if (userDoc.data() == null) return null;
    if (userDoc.exists == false) return null;
    userDoc.data().toString().log('UserRepository');

    return userDoc.data();
  }

  Future<AppUser?> getUser(String? userid) async {
    if (userid == null) return null;

    final userDoc = await _userRef(userid).get();

    if (userDoc.data() == null) return null;
    if (userDoc.exists == false) return null;
    userDoc.data().toString().log('UserRepository');

    return userDoc.data();
  }

  // check user by email if user exists in Firestore
  Future<AppUser?> getUserByEmail(String email) async {
    final querySnapshot = await firestore
        .collection('users')
        .where('email', isEqualTo: email)
        .limit(1)
        .get();

    if (querySnapshot.docs.isEmpty) return null;

    final userDoc = querySnapshot.docs.first;
    final user = userDoc.data();
    return AppUser.fromJson(user);
  }

  // Future<AppUser?> getUserByEmail(String email) async {
  //   await Future.delayed(const Duration(seconds: 1));
  //   final userId = sharedPreferences.getString(email);
  //   if (userId == null) throw Exception('User not found');
  //   final user = await getUser(userId);
  //   return user;
  // }

  // update user in Firestore
  Future<void> updateUser(AppUser user) async {
    final userRef = _userRef(user.userId);
    await userRef.set(user, SetOptions(merge: true));
  }

  // Future<void> deleteUser(String userid) async {
  //   await Future.delayed(const Duration(seconds: 1));
  //   await sharedPreferences.remove(userid);
  // }

  // create a new user in Firestore
  Future<AppUser> createUser(AppUser user) async {
    final userRef = _userRef(user.userId);
    await userRef.set(user);

    'User created in Firestore: ${user.userId}'.log('UserRepository');
    return user;
  }

  Future<AppUser?> processAuthenticatedUser(
    User user, {
    String name = 'User',
  }) async {
    final userId = user.uid;
    'Processing authenticated user: $userId'.log('processAuthenticatedUser');

    // Get user data from Firestore
    var firestoreUser = await getUser(userId);

    // User already exists in Firestore, return immediately
    if (firestoreUser != null) return firestoreUser;

    // If user not found in Firestore, create a new user
    // For social logins, we need to extract the provider data
    firestoreUser = AppUser(
      userId: userId,
      name: user.displayName ?? name,
      email: user.email ?? '',
      isActive: true,
    );

    // Create user in Firestore
    firestoreUser = await createUser(firestoreUser);
    'New user created in Firestore'.log('AuthBaseNotifier');

    return firestoreUser;
  }
}
