// chatroom.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:talksy/models/converters/converters.dart';

part 'chatroom.freezed.dart';
part 'chatroom.g.dart';

@freezed
abstract class Chatroom with _$Chatroom {
  const factory Chatroom({
    required String id,
    String? name,
    @Default('direct') String type, // 'group' or 'direct'
    required String createdBy,
    @TimestampConverter() required Timestamp createdAt,
    @TimestampConverter() Timestamp? updatedAt,
    required List<String> members,
    String? lastMessage,
    String? photoUrl,
    String? description,
  }) = _Chatroom;

  factory Chatroom.fromJson(Map<String, dynamic> json) =>
      _$ChatroomFromJson(json);
}
