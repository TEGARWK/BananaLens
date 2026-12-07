import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fruitlens/core/constants/app_strings.dart';
import 'package:fruitlens/core/platform/windows_desktop.dart';
import 'package:fruitlens/core/theme/app_theme.dart';
import 'package:fruitlens/providers/camera_providers.dart';
import 'package:fruitlens/services/camera_access.dart';
import 'package:fruitlens/ui/screens/auth_screen.dart';
import 'package:fruitlens/ui/screens/chat_screen.dart';
import 'package:fruitlens/ui/screens/scan_screen.dart';
import 'package:fruitlens/ui/screens/windows_scan_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestPhotoSource implements PhotoSource {
  _TestPhotoSource(this.pick);

  final Future<String?> Function() pick;

  @override
  Future<String?> pickFromGallery() => pick();
}

void main() {
  Widget app(PhotoSource source) => ProviderScope(
    overrides: [
      windowsDesktopProvider.overrideWithValue(true),
      photoSourceProvider.overrideWithValue(source),
      cameraAccessProvider.overrideWith(
        (_) => throw StateError('Camera access must stay uninitialized'),
      ),
    ],
    child: const MaterialApp(home: ScanScreen()),
  );

  testWidgets('Windows opens the file picker by keyboard and handles cancel', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(500, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    var picks = 0;
    await tester.pumpWidget(
      app(
        _TestPhotoSource(() async {
          picks++;
          return null;
        }),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(WindowsScanScreen), findsOneWidget);
    expect(find.text(AppStrings.windowsScanDescription), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(picks, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('file picker error is visible and the action can be retried', (
    tester,
  ) async {
    await tester.pumpWidget(
      app(
        _TestPhotoSource(() async {
          throw const FormatException(AppStrings.windowsImageFormatError);
        }),
      ),
    );
    final button = find.byWidgetPredicate((widget) => widget is FilledButton);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.windowsImageFormatError), findsOneWidget);
    expect(tester.widget<FilledButton>(button).onPressed, isNotNull);
  });

  test('JPEG and PNG paths can contain Unicode and spaces', () {
    const paths = [
      r'C:\Foto uji\Pisang matang é.JPG',
      r'C:\Foto uji\新しい画像.png',
    ];
    for (final path in paths) {
      expect(
        () => ImagePickerPhotoSource.validateDesktopImagePath(path),
        returnsNormally,
      );
    }
    expect(
      () => ImagePickerPhotoSource.validateDesktopImagePath('gambar.gif'),
      throwsFormatException,
    );
  });

  testWidgets('desktop auth and chat show their local capabilities', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(900, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    Widget desktop(Widget screen) => ProviderScope(
      key: ValueKey(screen.runtimeType),
      overrides: [windowsDesktopProvider.overrideWithValue(true)],
      child: MaterialApp(theme: AppTheme.lightTheme, home: screen),
    );

    await tester.pumpWidget(desktop(const AuthScreen()));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.windowsLocalAccount), findsOneWidget);
    expect(find.text('Masuk dengan Google'), findsNothing);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(desktop(const ChatScreen()));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.windowsChatDemo), findsOneWidget);
    expect(find.text(AppStrings.windowsChatDemoDescription), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
