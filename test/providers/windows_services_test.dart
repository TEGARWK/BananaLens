import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fruitlens/core/platform/windows_desktop.dart';
import 'package:fruitlens/providers/academic_gemini_provider.dart';
import 'package:fruitlens/providers/auth_providers.dart';
import 'package:fruitlens/providers/recipe_gating_provider.dart';
import 'package:fruitlens/providers/service_providers.dart';
import 'package:fruitlens/services/auth_service.dart';
import 'package:fruitlens/services/fake_chat_service.dart';
import 'package:fruitlens/services/firestore_sync_service.dart';
import 'package:fruitlens/services/gemini_chat_service.dart';
import 'package:fruitlens/services/gemini_recipe_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Windows uses local adapters by default', () async {
    SharedPreferences.setMockInitialValues({});
    final container = ProviderContainer(
      overrides: [windowsDesktopProvider.overrideWithValue(true)],
    );
    addTearDown(container.dispose);

    expect(container.read(authServiceProvider), isA<LocalAuthService>());
    expect(
      container.read(cloudSyncServiceProvider),
      isA<NoOpCloudSyncService>(),
    );
    expect(container.read(chatServiceProvider), isA<FakeChatService>());
    expect(container.read(liveRecipeGeneratorProvider), isNull);

    final auth = container.read(authServiceProvider);
    final profile = await auth.register(
      'qa@bananalens.invalid',
      'local-test-only',
      'Penguji Windows',
    );
    expect((await LocalAuthService().getCurrentUser())?.uid, profile.uid);
  });

  test('academic configuration switches only chat and recipe providers', () {
    final container = ProviderContainer(
      overrides: [
        windowsDesktopProvider.overrideWithValue(true),
        academicGeminiProvider.overrideWithValue((
          apiKey: 'unit-test-placeholder',
          modelName: 'unit-test-model',
        )),
      ],
    );
    addTearDown(container.dispose);

    expect(container.read(chatServiceProvider), isA<GeminiChatService>());
    expect(
      container.read(liveRecipeGeneratorProvider),
      isA<GeminiRecipeService>(),
    );
    expect(container.read(authServiceProvider), isA<LocalAuthService>());
    expect(
      container.read(cloudSyncServiceProvider),
      isA<NoOpCloudSyncService>(),
    );
  });
}
