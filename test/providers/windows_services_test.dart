import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fruitlens/core/platform/windows_desktop.dart';
import 'package:fruitlens/providers/auth_providers.dart';
import 'package:fruitlens/providers/recipe_gating_provider.dart';
import 'package:fruitlens/providers/service_providers.dart';
import 'package:fruitlens/services/auth_service.dart';
import 'package:fruitlens/services/fake_chat_service.dart';
import 'package:fruitlens/services/firestore_sync_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Windows uses local adapters even with Gemini configured', () async {
    SharedPreferences.setMockInitialValues({});
    dotenv.loadFromString(envString: 'GEMINI_API_KEY=unit-test-placeholder');
    addTearDown(dotenv.clean);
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
}
