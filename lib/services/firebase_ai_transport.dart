import 'dart:async';
import 'dart:io';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:http/http.dart' as http;

const firebaseGeminiModel = 'gemini-3.5-flash-lite';

enum AiFailureKind {
  offline,
  timeout,
  quota,
  unavailable,
  attestation,
  invalid,
}

final class AiFailure implements Exception {
  const AiFailure(this.kind);

  final AiFailureKind kind;
}

typedef AiTextGenerator =
    Future<String?> Function(
      List<Content> contents, {
      required GenerationConfig config,
      Content? systemInstruction,
    });

Future<String?> requestAiText(
  Future<String?> Function() request, {
  Duration timeout = const Duration(seconds: 12),
}) async {
  try {
    return await request().timeout(timeout);
  } on AiFailure {
    rethrow;
  } on TimeoutException {
    throw const AiFailure(AiFailureKind.timeout);
  } on SocketException {
    throw const AiFailure(AiFailureKind.offline);
  } on http.ClientException {
    throw const AiFailure(AiFailureKind.offline);
  } on FirebaseAIException catch (error) {
    final message = error.message.toLowerCase();
    if (message.contains('quota') || message.contains('resource_exhausted')) {
      throw const AiFailure(AiFailureKind.quota);
    }
    if (message.contains('app check') || message.contains('attestation')) {
      throw const AiFailure(AiFailureKind.attestation);
    }
    throw const AiFailure(AiFailureKind.unavailable);
  } on FirebaseException catch (error) {
    throw AiFailure(
      error.plugin == 'firebase_app_check'
          ? AiFailureKind.attestation
          : AiFailureKind.unavailable,
    );
  } on FormatException {
    throw const AiFailure(AiFailureKind.invalid);
  } catch (_) {
    // The pinned SDK can report API errors through a message-only exception.
    // Its raw body is never displayed or logged.
    throw const AiFailure(AiFailureKind.unavailable);
  }
}

final class FirebaseAiTransport {
  FirebaseAiTransport(FirebaseApp app, this._appCheck)
    : _backend = FirebaseAI.googleAI(app: app, appCheck: _appCheck);

  final FirebaseAI _backend;
  final FirebaseAppCheck _appCheck;

  Future<String?> generate(
    List<Content> contents, {
    required GenerationConfig config,
    Content? systemInstruction,
  }) {
    return requestAiText(() async {
      final token = await _appCheck.getToken();
      if (token == null || token.isEmpty) {
        throw const AiFailure(AiFailureKind.attestation);
      }
      final model = _backend.generativeModel(
        model: firebaseGeminiModel,
        generationConfig: config,
        systemInstruction: systemInstruction,
      );
      final response = await model.generateContent(contents);
      return response.text;
    });
  }
}
