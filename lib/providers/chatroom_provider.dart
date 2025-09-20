import 'dart:async';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:talksy/repositories/chatroom_repository.dart';
import 'package:talksy/utils/logging_extensions.dart';

final chatroomProvider = AsyncNotifierProvider<ChatroomNotifier, void>(
  ChatroomNotifier.new,
);

class ChatroomNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> addChatroom(String userId) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(chatroomRepositoryProvider).createChatRoom(userId);
      state = const AsyncValue.data(null); // Set success state
    } catch (e, stack) {
      state = AsyncValue.error(e, stack); // Set error state properly
      e.toString().log('Chatroom_Provider->addChatroom');
    }
  }
}
