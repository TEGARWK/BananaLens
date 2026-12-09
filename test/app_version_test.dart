import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fruitlens/core/constants/app_strings.dart';

void main() {
  test('profile version and Windows fallback match pubspec', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final version = RegExp(
      r'^version:[ \t]*(\d+\.\d+\.\d+)\+(\d+)[ \t]*$',
      multiLine: true,
    ).firstMatch(pubspec.replaceAll('\r\n', '\n'));
    expect(version, isNotNull);
    final versionName = version!.group(1)!;
    final buildNumber = version.group(2)!;
    final resource = File('windows/runner/Runner.rc').readAsStringSync();
    expect(AppStrings.appVersion, versionName);
    expect(
      resource,
      contains('#define VERSION_AS_STRING "$versionName.$buildNumber"'),
    );
    expect(
      resource,
      contains(
        '#define VERSION_AS_NUMBER ${versionName.replaceAll('.', ',')},$buildNumber',
      ),
    );
  });
}
