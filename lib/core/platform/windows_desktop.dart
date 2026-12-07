import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Selects the local desktop services at bootstrap and in provider overrides.
bool get isWindowsDesktop =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.windows;

final windowsDesktopProvider = Provider<bool>((ref) => isWindowsDesktop);
