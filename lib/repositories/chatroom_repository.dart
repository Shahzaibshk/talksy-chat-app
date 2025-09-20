import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:talksy/models/chatroom/chatroom.dart';
import 'package:talksy/repositories/user_repository.dart';
import 'package:talksy/utils/logging_extensions.dart';

final chatroomRepositoryProvider = Provider<ChatroomRepository>((ref) {
  return ChatroomRepository(ref);
});

class ChatroomRepository {
  final Ref ref;
  ChatroomRepository(this.ref);
  final chatroomRef = FirebaseFirestore.instance
      .collection('chatrooms')
      .withConverter(
        fromFirestore: (snapshot, options) {
          return snapshot.data()!;
        },
        toFirestore: (value, options) {
          return value;
        },
      );
  // create a new chatroom by making sorting id of current user and other user id
  Future<void> createChatRoom(String userName) async {
    // check if user exist in firestore
    final otherUserData = await ref
        .read(userRepositoryProvider)
        .getUserByEmail(userName);

    if (otherUserData == null) {
      throw Exception('User does not exist');
    }
    final otherUserId = otherUserData.userId;

    final currentUserId = FirebaseAuth.instance.currentUser!.uid;
    final List chatRoomId = [currentUserId, otherUserId]
      ..sort()
      ..join('_');
    final roomId = "${chatRoomId[0]}_${chatRoomId[1]}";
    final roomDoc = await chatroomRef.doc(roomId).get();
    if (roomDoc.exists) {
      'Chatroom already exists'.log('Chatroom_Repository->createChatRoom');
      return;
    }

    final room = Chatroom(
      id: roomId,
      createdBy: currentUserId,
      createdAt: Timestamp.now(),
      members: [currentUserId, otherUserId],
    );

    await chatroomRef.doc(roomId).set(room.toJson());
  }
}
