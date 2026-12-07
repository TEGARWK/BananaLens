import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fruitlens/data/models/chat_turn.dart';
import 'package:fruitlens/services/chat_service.dart';
import 'package:fruitlens/services/gemini_chat_service.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  group('GeminiChatService Tests', () {
    test('throws ChatFailure when apiKey is empty', () async {
      final service = GeminiChatService(apiKey: '');
      expect(
        () => service.send(
          history: const <ChatTurn>[],
          message: 'Halo, pisang ini aman dimakan?',
        ),
        throwsA(
          isA<ChatFailure>().having(
            (e) => e.message,
            'message',
            contains('Kunci API Gemini belum dikonfigurasi'),
          ),
        ),
      );
    });

    test('sends the scan context and returns the Gemini reply', () async {
      const message = 'Bagaimana menyimpan pisang?';
      const scanContext = 'Pisang matang';
      const reply = 'Simpan pisang matang di tempat sejuk.';
      final client = MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.url.path, endsWith(':generateContent'));
        expect(
          jsonDecode(request.body),
          containsPair('contents', [
            {
              'role': 'user',
              'parts': [
                {
                  'text':
                      '[Konteks Buah yang Dipindai: $scanContext]\n$message',
                },
              ],
            },
          ]),
        );
        return http.Response(
          jsonEncode({
            'candidates': [
              {
                'content': {
                  'role': 'model',
                  'parts': [
                    {'text': reply},
                  ],
                },
                'finishReason': 'STOP',
              },
            ],
          }),
          200,
          headers: {'content-type': 'application/json'},
        );
      });
      addTearDown(client.close);
      final service = _serviceWithClient(client);

      expect(
        await service.send(
          history: const <ChatTurn>[],
          message: message,
          scanContext: scanContext,
        ),
        reply,
      );
    });

    test('maps a lost connection to ChatFailure', () async {
      final client = MockClient((request) async {
        throw http.ClientException('Connection unavailable: private-sentinel');
      });
      addTearDown(client.close);
      final service = _serviceWithClient(client);

      await expectLater(
        service.send(
          history: const <ChatTurn>[],
          message: 'Bagaimana menyimpan pisang?',
        ),
        throwsA(
          isA<ChatFailure>().having(
            (error) => error.message,
            'message',
            isNot(contains('private-sentinel')),
          ),
        ),
      );
    });

    test(
      'system instruction contains nutrition, culinary, guardrail, and anti-greeting guidelines',
      () {
        final instruction = GeminiChatService.systemInstruction.toLowerCase();
        expect(instruction, contains('bananalens ai'));
        expect(instruction, contains('kematangan'));
        expect(instruction, contains('peringatan keselamatan pangan'));
        expect(instruction, contains('batasan pembahasan'));
        expect(instruction, contains('jangan pernah mengulang sapaan'));
      },
    );
  });
}

GeminiChatService _serviceWithClient(http.Client client) {
  const testKey = 'test-key';
  return GeminiChatService(
    apiKey: testKey,
    model: GenerativeModel(
      model: 'test-model',
      apiKey: testKey,
      httpClient: client,
    ),
  );
}
