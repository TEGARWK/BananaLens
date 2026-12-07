import 'package:firebase_ai/firebase_ai.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fruitlens/core/platform/windows_desktop.dart';
import 'package:fruitlens/data/repositories/fruit_info_repository.dart';
import 'package:fruitlens/data/repositories/recipe_repository.dart';
import 'package:fruitlens/providers/firebase_ai_provider.dart';
import 'package:fruitlens/services/chat_service.dart';
import 'package:fruitlens/services/fake_chat_service.dart';
import 'package:fruitlens/services/firestore_sync_service.dart';
import 'package:fruitlens/services/gemini_chat_service.dart';
import 'package:fruitlens/services/on_device_scan_service.dart';
import 'package:fruitlens/services/scan_service.dart';

// On-device inference: Google ML Kit + TFLite MobileNetV3Small + Masked HSV + PCA + SVM
final scanServiceProvider = Provider<ScanService>((ref) {
  final service = OnDeviceScanService(
    useMlKit: !ref.watch(windowsDesktopProvider),
  );
  ref.onDispose(service.dispose);
  return service;
});

final cloudSyncServiceProvider = Provider<CloudSyncService>((ref) {
  if (!ref.watch(windowsDesktopProvider) && Firebase.apps.isNotEmpty) {
    return FirestoreSyncService();
  }
  return NoOpCloudSyncService();
});

final chatServiceProvider = Provider<ChatService>((ref) {
  final transport = ref.watch(androidAiTransportProvider);
  if (transport == null) return FakeChatService();
  return GeminiChatService(
    (contents) => transport(
      contents,
      config: GenerationConfig(maxOutputTokens: 768),
      systemInstruction: Content.system(GeminiChatService.systemInstruction),
    ),
  );
});

final fruitInfoRepositoryProvider = Provider<FruitInfoRepository>(
  (ref) => SqfliteFruitInfoRepository(),
);

final recipeRepositoryProvider = Provider<RecipeRepository>(
  (ref) => SqfliteRecipeRepository(),
);
