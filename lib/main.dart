import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:talksy/app_theme.dart';
import 'package:talksy/firebase_options.dart';
import 'package:talksy/providers/router_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e, st) {
    log('Error initializing Firebase', error: e, stackTrace: st);
    rethrow; // remove after you fix it
  }
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navigationProvider = ref.watch(routerProvider);
    return MaterialApp.router(
      routerConfig: navigationProvider.router,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.system,
    );
  }
}
