import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:talksy/models/converters/converters.dart';

part 'message.freezed.dart';
part 'message.g.dart';

@freezed
abstract class Message with _$Message {
  const factory Message({
    required String id,
    required String text,
    required String senderId,
    required String senderName,
    String? senderPhotoUrl,
    @TimestampConverter() required DateTime sendAt,
    @Default('text') String type,
    @Default([]) List<String> readBy,
    @Default(false) bool edited,
    @TimestampConverter() DateTime? editedAt,
    String? replyToMessageId,
  }) = _Message;

  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);
}
