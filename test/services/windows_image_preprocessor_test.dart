import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fruitlens/core/constants/app_strings.dart';
import 'package:fruitlens/services/on_device_image_preprocessor.dart';
import 'package:image/image.dart' as img;

void main() {
  test(
    'Windows accepts JPEG and PNG and shares the model input dimensions',
    () {
      final image = img.Image(width: 24, height: 24);
      for (final bytes in [img.encodeJpg(image), img.encodePng(image)]) {
        final data = OnDeviceImagePreprocessor.processImageBytes(
          bytes,
          jpegOrPngOnly: true,
        );
        expect(data.rgbBytes, hasLength(224 * 224 * 3));
        expect(data.hsvFeatures, hasLength(30));
      }
    },
  );

  test('Windows rejects a decodable format other than JPEG or PNG', () {
    final image = img.Image(width: 24, height: 24);
    expect(
      () => OnDeviceImagePreprocessor.processImageBytes(
        img.encodeBmp(image),
        jpegOrPngOnly: true,
      ),
      throwsA(
        isA<FormatException>().having(
          (error) => error.message,
          'message',
          AppStrings.windowsImageFormatError,
        ),
      ),
    );
  });

  test('Windows reports corrupt contents as an unreadable photo', () {
    expect(
      () => OnDeviceImagePreprocessor.processImageBytes(
        Uint8List.fromList([0xFF, 0xD8, 0xFF]),
        jpegOrPngOnly: true,
      ),
      throwsA(
        isA<FormatException>().having(
          (error) => error.message,
          'message',
          AppStrings.windowsImageReadError,
        ),
      ),
    );
  });
}
