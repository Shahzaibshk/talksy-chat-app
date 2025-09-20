import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:talksy/providers/chatroom_provider.dart';
import 'package:talksy/utils/utils.dart';
import 'package:talksy/widgets/primary_button.dart';
import 'package:talksy/widgets/primary_text_field.dart';

class TabsView extends HookConsumerWidget {
  static const String routeName = 'tabs';
  static const String routeLocation = '/$routeName';
  const TabsView({super.key, required this.statefulNavigationShell});
  final StatefulNavigationShell statefulNavigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = useTextEditingController();
    return Scaffold(
      body: statefulNavigationShell,
      bottomNavigationBar: _BottomNavigationBar(
        statefulNavigationShell: statefulNavigationShell,
      ),
      floatingActionButton: statefulNavigationShell.currentIndex == 0
          ? FloatingActionButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text('Add New User'),
                      content: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Start chat with a new user.'),
                          16.heightBox,
                          PrimaryTextField(
                            contentPadding: const EdgeInsets.all(0),
                            hintText: 'Enter username or email',
                            controller: controller,
                          ),
                        ],
                      ),
                      actions: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          spacing: 8,
                          children: [
                            TextButton(
                              onPressed: () => context.pop(),
                              child: const Text('Cancel'),
                            ),
                            PrimaryButton(
                              width: 30,
                              verticalPadding: 4,
                              onTap: () async {
                                await ref
                                    .read(chatroomProvider.notifier)
                                    .addChatroom(controller.text.trim());
                                context.pop();
                              },
                              text: 'Add',
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                );
              },
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.chat),
            )
          : null,
    );
  }
}

class _BottomNavigationBar extends StatelessWidget {
  const _BottomNavigationBar({required this.statefulNavigationShell});

  final StatefulNavigationShell statefulNavigationShell;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: context.adaptive54,
      selectedFontSize: 15,
      unselectedFontSize: 15,
      backgroundColor: context.cardColor,
      enableFeedback: true,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Chat'),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Profile'),
      ],
      currentIndex: statefulNavigationShell.currentIndex,
      onTap: (index) {
        statefulNavigationShell.goBranch(
          index,
          initialLocation: index == statefulNavigationShell.currentIndex,
        );
      },
    );
  }
}
