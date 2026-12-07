import 'dart:math' as math;
import 'dart:typed_data';
import 'package:fruitlens/core/constants/app_strings.dart';
import 'package:image/image.dart' as img;

/// Pigment coverage ratios inside the center-cropped fruit region.
class PigmentRatios {
  const PigmentRatios({
    required this.greenRatio,
    required this.yellowRatio,
    required this.brownDarkRatio,
    required this.activePixelCount,
    this.nonBananaVividRatio = 0.0,
  });

  const PigmentRatios.empty()
    : greenRatio = 0.0,
      yellowRatio = 0.0,
      brownDarkRatio = 0.0,
      activePixelCount = 0,
      nonBananaVividRatio = 0.0;

  final double greenRatio;
  final double yellowRatio;
  final double brownDarkRatio;
  final int activePixelCount;

  /// Ratio of vivid red/orange/pink/purple pixels unlikely to be any banana stage.
  final double nonBananaVividRatio;
}

/// Preprocessed image payload ready for MobileNetV3 TFLite + Masked HSV extraction.
class PreprocessedImageData {
  const PreprocessedImageData({
    required this.cnnInputTensor,
    required this.hsvFeatures,
    required this.rgbBytes,
    this.pigmentRatios = const PigmentRatios.empty(),
  });

  /// Flattened `[224 * 224 * 3]` float32 RGB values in `[0.0, 255.0]` matching MobileNetV3Small.
  final Float32List cnnInputTensor;

  /// Flattened `[224 * 224 * 3]` uint8 RGB bytes for quantized TFLite models (e.g. Banana Gate).
  final Uint8List rgbBytes;

  /// 30-dim weighted HSV histogram + moments vector matching the Python training pipeline.
  final Float32List hsvFeatures;

  /// Explicit chlorophyll/yellow/brown pixel ratios for post-SVM color calibration.
  final PigmentRatios pigmentRatios;
}

/// Pure-Dart image preprocessing matching OpenCV & PIL Colab preprocessing.
abstract final class OnDeviceImagePreprocessor {
  static const int inputSize = 224;
  static const double cropMarginRatio = 0.12;

  /// Decodes raw file bytes, applies EXIF orientation, resizes to 224x224,
  /// and extracts both CNN float32 tensor and masked 30-dim HSV vector.
  static PreprocessedImageData processImageBytes(
    Uint8List imageBytes, {
    double hsvWeight = 2.5,
    bool jpegOrPngOnly = false,
  }) {
    final decoded = jpegOrPngOnly
        ? _decodeDesktopImage(imageBytes)
        : img.decodeImage(imageBytes);
    if (decoded == null) {
      throw const FormatException(
        'Foto tidak bisa dibuka. Coba pilih atau ambil foto lain.',
      );
    }

    final oriented = img.bakeOrientation(decoded);
    final resized = img.copyResize(
      oriented,
      width: inputSize,
      height: inputSize,
      interpolation: img.Interpolation.linear,
    );
    final hasAlpha = resized.numChannels == 4;
    final uint8Image = resized.format == img.Format.uint8
        ? resized
        : resized.convert(
            format: img.Format.uint8,
            numChannels: resized.numChannels,
          );

    final rgbBytes = Uint8List(inputSize * inputSize * 3);
    final cnnInput = Float32List(inputSize * inputSize * 3);

    int idx = 0;
    for (int y = 0; y < inputSize; y++) {
      for (int x = 0; x < inputSize; x++) {
        final pixel = uint8Image.getPixel(x, y);
        int r = pixel.r.toInt();
        int g = pixel.g.toInt();
        int b = pixel.b.toInt();
        if (hasAlpha) {
          final a = pixel.a.toDouble() / 255.0;
          r = (r * a + 255.0 * (1.0 - a)).round().clamp(0, 255);
          g = (g * a + 255.0 * (1.0 - a)).round().clamp(0, 255);
          b = (b * a + 255.0 * (1.0 - a)).round().clamp(0, 255);
        }
        rgbBytes[idx] = r;
        rgbBytes[idx + 1] = g;
        rgbBytes[idx + 2] = b;
        cnnInput[idx] = r.toDouble();
        cnnInput[idx + 1] = g.toDouble();
        cnnInput[idx + 2] = b.toDouble();
        idx += 3;
      }
    }

    final hsvFeatures = extractMaskedHsvFeatures(
      rgbBytes,
      width: inputSize,
      height: inputSize,
      hsvWeight: hsvWeight,
    );
    final pigmentRatios = analyzePigmentRatios(
      rgbBytes,
      width: inputSize,
      height: inputSize,
    );

    return PreprocessedImageData(
      cnnInputTensor: cnnInput,
      rgbBytes: rgbBytes,
      hsvFeatures: hsvFeatures,
      pigmentRatios: pigmentRatios,
    );
  }

  static img.Image? _decodeDesktopImage(Uint8List bytes) {
    final decoder = img.findDecoderForData(bytes);
    if (decoder == null) {
      throw const FormatException(AppStrings.windowsImageReadError);
    }
    if (decoder is! img.JpegDecoder && decoder is! img.PngDecoder) {
      throw const FormatException(AppStrings.windowsImageFormatError);
    }
    try {
      final image = decoder.decode(bytes);
      if (image != null) return image;
    } catch (_) {
      throw const FormatException(AppStrings.windowsImageReadError);
    }
    throw const FormatException(AppStrings.windowsImageReadError);
  }

  /// Scans the center-cropped 224x224 region and separates fruit pixels from
  /// neutral backgrounds (`S >= 28` and `V >= 20`) to measure chlorophyll green
  /// dominance (`Hue 31..88` OpenCV scale and `G > R + 5`).
  static PigmentRatios analyzePigmentRatios(
    Uint8List rgbBytes, {
    int width = inputSize,
    int height = inputSize,
  }) {
    final mh = (height * cropMarginRatio).toInt();
    final mw = (width * cropMarginRatio).toInt();
    final startY = mh;
    final endY = height - mh;
    final startX = mw;
    final endX = width - mw;

    int activeCount = 0;
    int vividSampleCount = 0;
    int greenCount = 0;
    int yellowCount = 0;
    int brownDarkCount = 0;
    int nonBananaVividCount = 0;

    for (int y = startY; y < endY; y++) {
      for (int x = startX; x < endX; x++) {
        final p = (y * width + x) * 3;
        final r = rgbBytes[p];
        final g = rgbBytes[p + 1];
        final b = rgbBytes[p + 2];
        final (h, s, v) = rgbToOpenCvHsv(r, g, b);

        // Ignore white/grey neutral backgrounds and dark shadows/asphalt.
        if (s < 28 || v < 20) continue;
        if (v < 85 && s < 75) continue;

        vividSampleCount++;
        final isVividRedOrange = (h <= 15 || h >= 165) && s >= 140 && v >= 145;
        final isPurpleMagenta = h >= 125 && h <= 164 && s >= 45 && v >= 20;
        final isVividBlue = h >= 100 && h < 125 && s >= 100 && v >= 60;
        if (isVividRedOrange || isPurpleMagenta || isVividBlue) {
          nonBananaVividCount++;
        }

        // Banana pigment mask matching Python `calibrate_4class_probs` (`H <= 90`).
        if (h > 90) continue;
        activeCount++;

        if ((h >= 31 && h <= 88 && v >= 40) || (g > r + 5 && g > b + 15)) {
          greenCount++;
        }
        if (h >= 18 && h < 31 && v >= 110 && r >= g) {
          yellowCount++;
        }
        if (h < 18 || v < 110) {
          brownDarkCount++;
        }
      }
    }

    if (activeCount == 0 && vividSampleCount == 0) {
      return const PigmentRatios.empty();
    }

    return PigmentRatios(
      greenRatio: activeCount == 0 ? 0.0 : greenCount / activeCount,
      yellowRatio: activeCount == 0 ? 0.0 : yellowCount / activeCount,
      brownDarkRatio: activeCount == 0 ? 0.0 : brownDarkCount / activeCount,
      activePixelCount: activeCount,
      nonBananaVividRatio: vividSampleCount == 0
          ? 0.0
          : nonBananaVividCount / vividSampleCount,
    );
  }

  /// Extracts 30 HSV features with 12% center-crop and banana-spectrum masking:
  /// Hue [0..85], Saturation [28..255], Value [20..255] (OpenCV HSV scale).
  static Float32List extractMaskedHsvFeatures(
    Uint8List rgbBytes, {
    int width = inputSize,
    int height = inputSize,
    double hsvWeight = 2.5,
  }) {
    final mh = (height * cropMarginRatio).toInt();
    final mw = (width * cropMarginRatio).toInt();
    final startY = mh;
    final endY = height - mh;
    final startX = mw;
    final endX = width - mw;

    final croppedCount = (endY - startY) * (endX - startX);
    final hVals = Uint8List(croppedCount);
    final sVals = Uint8List(croppedCount);
    final vVals = Uint8List(croppedCount);
    final maskFlags = Uint8List(croppedCount);

    int maskCount = 0;
    int cIdx = 0;
    for (int y = startY; y < endY; y++) {
      for (int x = startX; x < endX; x++) {
        final p = (y * width + x) * 3;
        final (h, s, v) = rgbToOpenCvHsv(
          rgbBytes[p],
          rgbBytes[p + 1],
          rgbBytes[p + 2],
        );
        hVals[cIdx] = h;
        sVals[cIdx] = s;
        vVals[cIdx] = v;
        if (h <= 85 && s >= 28 && v >= 20) {
          maskFlags[cIdx] = 1;
          maskCount++;
        }
        cIdx++;
      }
    }

    final useMask = maskCount >= 50;
    final hHist = Float64List(12);
    final sHist = Float64List(5);
    final vHist = Float64List(5);

    double sumH = 0, sumS = 0;
    double sqH = 0, sqS = 0;
    int activeCount = 0;
    int greenPx = 0, yellowPx = 0, brownSpotPx = 0, darkRottenPx = 0;

    for (int i = 0; i < croppedCount; i++) {
      if (useMask && maskFlags[i] == 0) continue;

      final h = hVals[i];
      final s = sVals[i];
      final v = vVals[i];

      if (h < 90) {
        final hBin = (h * 12) ~/ 90;
        if (hBin >= 0 && hBin < 12) {
          hHist[hBin] += 1.0;
        }
      }
      sHist[(s * 5) ~/ 256] += 1.0;
      vHist[(v * 5) ~/ 256] += 1.0;

      sumH += h;
      sumS += s;
      sqH += h * h;
      sqS += s * s;

      if (h >= 31 && h <= 85 && v >= 40) {
        greenPx++;
      } else if (h >= 18 && h < 31 && v >= 110) {
        yellowPx++;
      } else if ((h < 18 && v >= 60) ||
          (h >= 18 && h < 31 && v >= 60 && v < 110)) {
        brownSpotPx++;
      }
      if (v < 60) {
        darkRottenPx++;
      }
      activeCount++;
    }

    _normalizeInPlace(hHist);
    _normalizeInPlace(sHist);
    _normalizeInPlace(vHist);

    final denom = activeCount > 0 ? activeCount.toDouble() : 1.0;
    final meanH = sumH / denom;
    final meanS = sumS / denom;
    final stdH = math.sqrt(math.max(0.0, (sqH / denom) - meanH * meanH));
    final stdS = math.sqrt(math.max(0.0, (sqS / denom) - meanS * meanS));
    final ratioDenom = activeCount + 1e-7;

    // 12 Hue + 5 Sat + 5 Val + 2 Mean(H,S) + 2 Std(H,S) + 4 Pigment Ratios = 30
    final result = Float32List(30);
    int out = 0;
    for (int i = 0; i < 12; i++) {
      result[out++] = hHist[i] * hsvWeight;
    }
    for (int i = 0; i < 5; i++) {
      result[out++] = sHist[i] * hsvWeight;
    }
    for (int i = 0; i < 5; i++) {
      result[out++] = vHist[i] * hsvWeight;
    }
    result[out++] = (meanH / 255.0) * hsvWeight;
    result[out++] = (meanS / 255.0) * hsvWeight;
    result[out++] = (stdH / 255.0) * hsvWeight;
    result[out++] = (stdS / 255.0) * hsvWeight;
    result[out++] = (greenPx / ratioDenom) * hsvWeight;
    result[out++] = (yellowPx / ratioDenom) * hsvWeight;
    result[out++] = (brownSpotPx / ratioDenom) * hsvWeight;
    result[out++] = (darkRottenPx / ratioDenom) * hsvWeight;

    return result;
  }

  /// Converts 8-bit RGB to OpenCV-compatible uint8 HSV (`H: 0..179`, `S: 0..255`, `V: 0..255`).
  static (int, int, int) rgbToOpenCvHsv(int r, int g, int b) {
    final vmax = math.max(r, math.max(g, b));
    final vmin = math.min(r, math.min(g, b));
    final diff = vmax - vmin;

    final v = vmax;
    final s = vmax == 0 ? 0 : ((255.0 * diff) / vmax).round().clamp(0, 255);

    double hDeg;
    if (diff == 0) {
      hDeg = 0.0;
    } else if (vmax == r) {
      hDeg = 60.0 * (g - b) / diff;
    } else if (vmax == g) {
      hDeg = 120.0 + 60.0 * (b - r) / diff;
    } else {
      hDeg = 240.0 + 60.0 * (r - g) / diff;
    }
    if (hDeg < 0) hDeg += 360.0;
    int h = (hDeg / 2.0).round();
    if (h >= 180) h = 0;

    return (h, s, v);
  }

  static void _normalizeInPlace(Float64List hist) {
    double sum = 0.0;
    for (int i = 0; i < hist.length; i++) {
      sum += hist[i];
    }
    final denom = sum + 1e-7;
    for (int i = 0; i < hist.length; i++) {
      hist[i] /= denom;
    }
  }
}
