import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef AcademicGeminiConfig = ({String apiKey, String modelName});

/// The opt-in flag is public. The credential exists only in the debug process.
final academicGeminiProvider = Provider<AcademicGeminiConfig?>((ref) {
  const enabled = bool.fromEnvironment('BANANALENS_ACADEMIC');
  if (!kDebugMode || !enabled || kIsWeb || !Platform.isWindows) return null;

  final apiKey = Platform.environment['GEMINI_API_KEY']?.trim();
  if (apiKey == null || apiKey.isEmpty) return null;
  final modelName = Platform.environment['GEMINI_MODEL']?.trim();
  return (
    apiKey: apiKey,
    modelName: modelName == null || modelName.isEmpty
        ? 'gemini-3.5-flash-lite'
        : modelName,
  );
});
