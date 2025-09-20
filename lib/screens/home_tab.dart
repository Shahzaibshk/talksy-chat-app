import 'package:flutter/material.dart';
import 'package:talksy/utils/app_colors.dart';
import 'package:talksy/utils/app_textstyle.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});
  static const String routeName = 'home';
  static const String routeLocation = '/$routeName';

  @override
  Widget build(BuildContext context) {
    // Example user data
    final String userName = "John Doe";
    final List<Map<String, dynamic>> chats = [
      {
        'name': 'Alice Smith',
        'lastMessage': 'See you soon!',
        'avatar': null,
        'unread': 2,
      },
      {
        'name': 'Bob Lee',
        'lastMessage': 'Thanks!',
        'avatar': 'https://randomuser.me/api/portraits/men/1.jpg',
        'unread': 0,
      },
      {
        'name': 'Charlie',
        'lastMessage': 'Let\'s catch up tomorrow.',
        'avatar': null,
        'unread': 5,
      },
      {
        'name': 'Diana Prince',
        'lastMessage': 'Meeting at 3 PM, don’t forget.',
        'avatar': 'https://randomuser.me/api/portraits/women/2.jpg',
        'unread': 1,
      },
      {
        'name': 'Ethan Hunt',
        'lastMessage': 'Mission completed successfully.',
        'avatar': null,
        'unread': 0,
      },
      {
        'name': 'Fiona Gallagher',
        'lastMessage': 'Let me know when you’re free.',
        'avatar': 'https://randomuser.me/api/portraits/women/3.jpg',
        'unread': 4,
      },
      {
        'name': 'George Clooney',
        'lastMessage': 'I’ll call you later.',
        'avatar': 'https://randomuser.me/api/portraits/men/4.jpg',
        'unread': 0,
      },
      {
        'name': 'Hannah Baker',
        'lastMessage': 'Can you send me the file?',
        'avatar': null,
        'unread': 3,
      },
      {
        'name': 'Ian Somerhalder',
        'lastMessage': 'See you at the event tonight!',
        'avatar': 'https://randomuser.me/api/portraits/men/5.jpg',
        'unread': 2,
      },
      {
        'name': 'Jasmine Khan',
        'lastMessage': 'Good night!',
        'avatar': 'https://randomuser.me/api/portraits/women/6.jpg',
        'unread': 0,
      },
      {
        'name': 'Kevin Hart',
        'lastMessage': 'Haha, that was funny!',
        'avatar': null,
        'unread': 7,
      },
      {
        'name': 'Lily Collins',
        'lastMessage': 'See you tomorrow morning.',
        'avatar': 'https://randomuser.me/api/portraits/women/7.jpg',
        'unread': 0,
      },
      {
        'name': 'Michael Jordan',
        'lastMessage': 'Game starts at 8.',
        'avatar': 'https://randomuser.me/api/portraits/men/8.jpg',
        'unread': 5,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(userName, style: AppTextstyle.lgBold),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.camera_alt_outlined,
              color: AppColors.primary,
            ),
            onPressed: () {},
            tooltip: 'Camera',
          ),
          IconButton(
            icon: const Icon(
              Icons.notifications_none_outlined,
              color: AppColors.primary,
            ),
            onPressed: () {},
            tooltip: 'Notifications',
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: chats.length,
        separatorBuilder:
            (context, index) => Divider(indent: 80, endIndent: 16, height: 0),
        itemBuilder: (context, index) {
          final chat = chats[index];
          final String name = chat['name'];
          final String? avatar = chat['avatar'];
          final String lastMessage = chat['lastMessage'];
          final int unread = chat['unread'];
          return ListTile(
            leading: _ChatAvatar(name: name, imageUrl: avatar),
            title: Text(name, style: AppTextstyle.mdBold),
            subtitle: Text(
              lastMessage,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextstyle.smRegular.copyWith(
                color: AppColors.lightgrey,
              ),
            ),
            trailing:
                unread > 0
                    ? Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        '$unread',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                    : null,
            onTap: () {},
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 4,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            tileColor: Colors.white,
            minLeadingWidth: 0,
          );
        },
      ),
      backgroundColor: const Color(0xFFF5F5F5),
    );
  }
}

class _ChatAvatar extends StatelessWidget {
  final String name;
  final String? imageUrl;
  const _ChatAvatar({required this.name, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return CircleAvatar(radius: 28, backgroundImage: NetworkImage(imageUrl!));
    } else {
      final initials =
          name.trim().isNotEmpty
              ? name
                  .trim()
                  .split(' ')
                  .map((e) => e.isNotEmpty ? e[0] : '')
                  .take(2)
                  .join()
                  .toUpperCase()
              : '';
      return CircleAvatar(
        radius: 28,
        backgroundColor: AppColors.primary.withOpacity(0.15),
        child: Text(
          initials,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: AppColors.primary,
          ),
        ),
      );
    }
  }
}
