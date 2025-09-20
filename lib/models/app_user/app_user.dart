import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:talksy/models/converters/converters.dart';

part 'app_user.freezed.dart';
part 'app_user.g.dart';

@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required String userId,
    required String name,
    required String email,
    @Default(false) bool isActive,
    @TimestampConverter() Timestamp? createdAt,
    @TimestampConverter() Timestamp? lastActiveAt,
    List<String>? tokens,
  }) = _AppUser;
  const AppUser._();

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);
  String toJsonSave() {
    final json = toJson();
    // Remove null values to avoid saving them in Firestore
    json.removeWhere((key, value) => value is Timestamp);
    return jsonEncode(json);
  }
}
