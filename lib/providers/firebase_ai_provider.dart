import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fruitlens/core/platform/windows_desktop.dart';
import 'package:fruitlens/services/firebase_ai_transport.dart';

bool get supportsFirebaseAi =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

final androidPlatformForAiProvider = Provider<bool>((ref) {
  return !ref.watch(windowsDesktopProvider) && supportsFirebaseAi;
});

final appCheckActivatedProvider = Provider<bool>((ref) => false);

final androidAiTransportProvider = Provider<AiTextGenerator?>((ref) {
  if (!ref.watch(androidPlatformForAiProvider) ||
      !ref.watch(appCheckActivatedProvider) ||
      Firebase.apps.isEmpty) {
    return null;
  }
  return FirebaseAiTransport(
    Firebase.app(),
    FirebaseAppCheck.instance,
  ).generate;
});

Future<bool> activateAndroidAppCheck() async {
  if (!supportsFirebaseAi || Firebase.apps.isEmpty) return false;
  try {
    await FirebaseAppCheck.instance
        .activate(androidProvider: AndroidProvider.playIntegrity)
        .timeout(const Duration(seconds: 5));
    return true;
  } catch (_) {
    // Firebase Auth, local scans and history can keep working.
    return false;
  }
}
