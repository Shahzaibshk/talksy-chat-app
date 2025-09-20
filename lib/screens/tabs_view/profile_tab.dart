import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:talksy/providers/user_provider.dart';
import 'package:talksy/screens/auth/login_screen.dart';
import 'package:talksy/utils/app_textstyle.dart';
import 'package:talksy/utils/utils.dart';

class ProfileTab extends ConsumerWidget {
  const ProfileTab({super.key});
  static const String routeName = 'profile';
  static const String routeLocation = '/$routeName';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(appUserProvider);
    final String? userImage = null; // Replace with image url if available

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile', style: AppTextstyle.lgBold),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        children: [
          Center(
            child: userImage != null && userImage.isNotEmpty
                ? CircleAvatar(
                    radius: 44,
                    backgroundImage: NetworkImage(userImage),
                  )
                : CircleAvatar(
                    radius: 44,
                    backgroundColor: AppColors.primary.withOpacity(0.15),
                    child: Text(
                      user!.name.trim().isNotEmpty
                          ? user.name
                                .trim()
                                .split(' ')
                                .map((e) => e.isNotEmpty ? e[0] : '')
                                .take(2)
                                .join()
                                .toUpperCase()
                          : '',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 16),
          Center(child: Text(user!.name, style: AppTextstyle.lgBold)),
          const SizedBox(height: 4),
          Center(
            child: Text(
              user.email,
              style: AppTextstyle.smRegular.copyWith(
                color: AppColors.lightgrey,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.edit, color: AppColors.primary),
                  title: const Text('Edit Profile', style: AppTextstyle.mdBold),
                  onTap: () {},
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: AppColors.lightgrey,
                  ),
                ),
                const Divider(indent: 16, endIndent: 16, height: 0),
                ListTile(
                  leading: const Icon(
                    Icons.color_lens_outlined,
                    color: AppColors.primary,
                  ),
                  title: const Text('Change Theme', style: AppTextstyle.mdBold),
                  onTap: () {},
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: AppColors.lightgrey,
                  ),
                ),
                const Divider(indent: 16, endIndent: 16, height: 0),
                ListTile(
                  leading: const Icon(
                    Icons.lock_outline,
                    color: AppColors.primary,
                  ),
                  title: const Text(
                    'Change Password',
                    style: AppTextstyle.mdBold,
                  ),
                  onTap: () {},
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: AppColors.lightgrey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            onPressed: () {
              context.showConfirmationSheet(
                title: 'Log Out',
                message: 'Are you sure you want to log out?',
                positiveButtonText: 'Log Out',
                negativeButtonText: 'Cancel',
                onPositiveAction: () {
                  context.pushReplacementNamed(LoginScreen.routeName);
                },
              );
            },
            icon: const Icon(Icons.logout, color: Colors.white),
            label: const Text(
              'Log Out',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: const Color(0xFFF5F5F5),
    );
  }
}
