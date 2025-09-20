import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talksy/utils/utils.dart';

class TabsView extends StatelessWidget {
  static const String routeName = 'tabs';
  static const String routeLocation = '/$routeName';
  const TabsView({super.key, required this.statefulNavigationShell});
  final StatefulNavigationShell statefulNavigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: statefulNavigationShell,
      bottomNavigationBar: _BottomNavigationBar(
        statefulNavigationShell: statefulNavigationShell,
      ),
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
