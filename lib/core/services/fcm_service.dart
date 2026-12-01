import 'package:flutter/material.dart';

class FcmService {
  static final FcmService _instance = FcmService._internal();
  factory FcmService() => _instance;
  FcmService._internal();

  String? get fcmToken => null;
  Future<void> initialize() async {}
  Future<void> showPermissionPromptIfNeeded(BuildContext context) async {}
  Future<void> syncToken() async {}
}
