import 'dart:async';
import 'dart:io';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fruitlens/core/constants/app_strings.dart';
import 'package:fruitlens/services/chat_service.dart';
import 'package:fruitlens/services/firebase_ai_transport.dart';
import 'package:fruitlens/services/gemini_chat_service.dart';

void main() {
  test('empty AI output throws ChatFailure', () async {
    final service = GeminiChatService((_) async => ' ');
    await expectLater(
      service.send(history: [], message: 'Apa ciri pisang matang?'),
      throwsA(
        isA<ChatFailure>().having(
          (error) => error.message,
          'message',
          AppStrings.aiEmptyReply,
        ),
      ),
    );
  });

  test('sends scan context as Firebase SDK content and returns reply', () async {
    final service = GeminiChatService((contents) async {
      expect(contents.single.toJson(), {
        'role': 'user',
        'parts': [
          {
            'text':
                '[Konteks Buah yang Dipindai: Pisang matang]\nBagaimana menyimpannya?',
          },
        ],
      });
      return 'Simpan di tempat sejuk.';
    });
    expect(
      await service.send(
        history: [],
        message: 'Bagaimana menyimpannya?',
        scanContext: 'Pisang matang',
      ),
      'Simpan di tempat sejuk.',
    );
  });

  test('lost connection maps to a safe offline message', () async {
    final service = GeminiChatService(
      (_) => requestAiText(
        () async => throw const SocketException('private-sentinel'),
      ),
    );
    await expectLater(
      service.send(history: [], message: 'Bagaimana menyimpan pisang?'),
      throwsA(
        isA<ChatFailure>().having(
          (error) => error.message,
          'message',
          AppStrings.aiOffline,
        ),
      ),
    );
  });

  test('system instructions retain food safety and chat guardrails', () {
    final instruction = GeminiChatService.systemInstruction.toLowerCase();
    expect(instruction, contains('bananalens ai'));
    expect(instruction, contains('kematangan'));
    expect(instruction, contains('peringatan keselamatan pangan'));
    expect(instruction, contains('batasan pembahasan'));
    expect(instruction, contains('jangan pernah mengulang sapaan'));
  });

  test('maps timed out requests to a retryable message', () async {
    final uncompleted = Completer<String?>();
    final service = GeminiChatService(
      (_) => requestAiText(() => uncompleted.future, timeout: Duration.zero),
    );
    await expectLater(
      service.send(history: [], message: 'Pisang matang?'),
      throwsA(
        isA<ChatFailure>().having(
          (error) => error.message,
          'message',
          AppStrings.aiTimeout,
        ),
      ),
    );
  });

  test(
    'maps quota and App Check rejections without exposing raw errors',
    () async {
      for (final (error, message) in [
        (
          FirebaseAIException('RESOURCE_EXHAUSTED: private-sentinel'),
          AppStrings.aiQuota,
        ),
        (
          FirebaseException(
            plugin: 'firebase_app_check',
            code: 'unknown',
            message: 'private-sentinel',
          ),
          AppStrings.aiDeviceUnavailable,
        ),
        (
          FirebaseAIException('Model not found: private-sentinel'),
          AppStrings.aiUnavailable,
        ),
      ]) {
        final service = GeminiChatService(
          (_) => requestAiText(() async => throw error),
        );
        await expectLater(
          service.send(history: [], message: 'Pisang matang?'),
          throwsA(
            isA<ChatFailure>().having(
              (failure) => failure.message,
              'message',
              message,
            ),
          ),
        );
      }
    },
  );
}
