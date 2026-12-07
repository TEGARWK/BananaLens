import 'dart:async';
import 'dart:io';
import 'dart:isolate';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fruitlens/core/constants/app_strings.dart';
import 'package:fruitlens/data/models/scan_outcome.dart';
import 'package:fruitlens/services/ml_kit_fruit_detector.dart';
import 'package:fruitlens/services/on_device_banana_gate.dart';
import 'package:fruitlens/services/on_device_image_preprocessor.dart';
import 'package:fruitlens/services/on_device_svm_classifier.dart';
import 'package:fruitlens/services/scan_service.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

/// On-device hybrid AI scanner combining:
/// 1. Google ML Kit Image Labeling (fast non-fruit/selfie pre-validation),
/// 2. Stage-1 ImageNet EfficientNet-Lite0 TFLite Banana Gate (class #954 = banana),
/// 3. Stage-2 TFLite MobileNetV3Small feature extractor (576 dims, isolate-executed),
/// 4. Masked HSV color descriptor (30 dims, isolate-executed),
/// 5. PCA + RBF SVM with Platt calibration (100% offline, no Python or .pkl).
class OnDeviceScanService implements ScanService {
  OnDeviceScanService({
    bool useMlKit = true,
    FruitObjectValidator? fruitValidator,
    BananaGate? bananaGate,
    Future<Float32List> Function(Float32List cnnInput)? extractCnnFeatures,
    Future<String> Function(String key)? loadString,
    Future<ByteData> Function(String key)? loadBinary,
    double minBananaKernelSimilarity = defaultMinBananaKernelSimilarity,
  }) : _fruitValidator = useMlKit
           ? fruitValidator ?? MlKitFruitValidator()
           : null,
       _bananaGate =
           bananaGate ??
           (!useMlKit || extractCnnFeatures == null
               ? TfliteImageNetBananaGate()
               : null),
       _customExtractCnnFeatures = extractCnnFeatures,
       _loadString = loadString ?? rootBundle.loadString,
       _loadBinary = loadBinary ?? rootBundle.load,
       _minBananaKernelSimilarity = minBananaKernelSimilarity;

  /// Optional minimum RBF kernel similarity threshold (disabled by default at 0.0
  /// because real-world banana bunches and rotten peels can have very low RBF
  /// kernel proximity in 130-dim feature space while still being classified
  /// accurately by the SVM decision boundary).
  static const double defaultMinBananaKernelSimilarity = 0.0;

  static const String tfliteAssetPath =
      'assets/models/mobilenet_v3_extractor.tflite';
  static const String svmMetaAssetPath = 'assets/models/svm_pisang_meta.json';
  static const String svmWeightsAssetPath =
      'assets/models/svm_pisang_weights.bin';

  final FruitObjectValidator? _fruitValidator;
  final BananaGate? _bananaGate;
  final Future<Float32List> Function(Float32List cnnInput)?
  _customExtractCnnFeatures;
  final Future<String> Function(String key) _loadString;
  final Future<ByteData> Function(String key) _loadBinary;
  final double _minBananaKernelSimilarity;

  OnDeviceSvmClassifier? _svmClassifier;
  Interpreter? _interpreter;
  IsolateInterpreter? _isolateInterpreter;
  Future<void>? _initFuture;

  Future<OnDeviceSvmClassifier> _ensureSvmLoaded() async {
    if (_svmClassifier != null) return _svmClassifier!;
    final metaJson = await _loadString(svmMetaAssetPath);
    final weightsData = await _loadBinary(svmWeightsAssetPath);
    final weightsBytes = weightsData.buffer.asUint8List(
      weightsData.offsetInBytes,
      weightsData.lengthInBytes,
    );
    _svmClassifier = OnDeviceSvmClassifier.fromAssets(
      metaJson: metaJson,
      weightsBytes: weightsBytes,
    );
    return _svmClassifier!;
  }

  Future<void> _ensureTfliteLoaded() async {
    if (_customExtractCnnFeatures != null || _isolateInterpreter != null) {
      return;
    }
    _initFuture ??= () async {
      final options = InterpreterOptions()..threads = 2;
      Interpreter? interpreter;
      try {
        interpreter = await Interpreter.fromAsset(
          tfliteAssetPath,
          options: options,
        );
        _isolateInterpreter = await IsolateInterpreter.create(
          address: interpreter.address,
          debugName: 'FruitLensMobileNetV3',
        );
        _interpreter = interpreter;
      } catch (_) {
        interpreter?.close();
        rethrow;
      } finally {
        options.delete();
      }
    }();
    try {
      await _initFuture;
    } catch (_) {
      _initFuture = null;
      rethrow;
    }
  }

  Future<Float32List> _extractCnnFeatures(
    Float32List cnnInput,
    int cnnDim,
  ) async {
    final custom = _customExtractCnnFeatures;
    if (custom != null) {
      return custom(cnnInput);
    }
    await _ensureTfliteLoaded();
    final iso = _isolateInterpreter!;
    // Output size follows the trained SVM scaler (cnn_scaler_mean length).
    final output = Float32List(cnnDim);
    await iso.run(cnnInput.buffer.asUint8List(), output.buffer);
    return output;
  }

  @override
  Future<ScanOutcome> scan(String imagePath) async {
    final file = File(imagePath);
    if (!await file.exists()) {
      return const ScanFailure('File foto tidak ditemukan di penyimpanan.');
    }

    try {
      // Android runs the ML Kit precheck. Windows relies on the TFLite gate.
      final validation = await _fruitValidator?.validate(imagePath);
      if (validation != null) {
        debugPrint(
          'OnDeviceScanService ML Kit -> likelyFruit=${validation.isLikelyFruitOrFood}, '
          'confidence=${validation.fruitConfidence.toStringAsFixed(2)}, '
          'labels=${validation.detectedLabels}',
        );
      }
      if (validation?.isLikelyFruitOrFood == false) {
        return const ScanUncertain();
      }

      // 2. Muat bobot SVM (binary) & gambar mentah
      final svm = await _ensureSvmLoaded();
      final rawBytes = await file.readAsBytes();

      // 3. Preprocessing gambar + Masked HSV (30 fitur) di background Isolate
      final hsvWeight = svm.hsvWeight;
      final jpegOrPngOnly = _fruitValidator == null;
      final preprocessed = await Isolate.run(
        () => OnDeviceImagePreprocessor.processImageBytes(
          rawBytes,
          hsvWeight: hsvWeight,
          jpegOrPngOnly: jpegOrPngOnly,
        ),
      );

      // 3b. Tolak buah non-pisang berwarna merah/oranye cerah/ungu dominan (jeruk, apel merah, stroberi, dll.)
      final pigment = preprocessed.pigmentRatios;
      if (pigment.activePixelCount >= 50 &&
          pigment.nonBananaVividRatio >= 0.45) {
        debugPrint(
          'OnDeviceScanService -> Rejected vivid non-banana color '
          'ratio=${pigment.nonBananaVividRatio.toStringAsFixed(2)}',
        );
        return const ScanUncertain();
      }

      // 3c. Stage-1 Banana Gate (ImageNet EfficientNet-Lite0, class #954 = banana)
      final gateResult = await _bananaGate?.checkBanana(preprocessed.rgbBytes);
      if (gateResult != null) {
        debugPrint(
          'OnDeviceScanService BananaGate -> isBanana=${gateResult.isBanana}, '
          'bananaProb=${gateResult.bananaProbability.toStringAsFixed(4)}, '
          'rank=${gateResult.bananaRank}, '
          'topClass=${gateResult.topClassIndex} (${gateResult.topProbability.toStringAsFixed(3)})',
        );
        if (!gateResult.isBanana) {
          return const ScanUncertain();
        }
      }

      // 4. Ekstraksi fitur CNN MobileNetV3Small via TFLite Isolate (dimensi mengikuti model)
      final cnnFeatures = await _extractCnnFeatures(
        preprocessed.cnnInputTensor,
        svm.cnnDim,
      );

      // 5. Klasifikasi PCA + RBF SVM + Platt Scaling + Kalibrasi Klorofil di background Isolate
      final prediction = await Isolate.run(
        () => svm.predict(
          cnnFeatures,
          preprocessed.hsvFeatures,
          pigmentRatios: preprocessed.pigmentRatios,
        ),
      );
      debugPrint(
        'OnDeviceScanService SVM -> class=${prediction.predictedClass}, '
        'confidence=${prediction.confidence.toStringAsFixed(3)}, '
        'pigment(g=${pigment.greenRatio.toStringAsFixed(2)}, '
        'y=${pigment.yellowRatio.toStringAsFixed(2)}, '
        'b=${pigment.brownDarkRatio.toStringAsFixed(2)}), '
        'probs=${prediction.probabilities}',
      );

      // 5b. Opsional: penolakan OOD jika threshold diaktifkan secara eksplisit
      if (_minBananaKernelSimilarity > 0 &&
          prediction.maxKernelSimilarity < _minBananaKernelSimilarity) {
        debugPrint(
          'OnDeviceScanService -> Rejected OOD non-banana '
          'maxSim=${prediction.maxKernelSimilarity.toStringAsFixed(4)} '
          '< ${_minBananaKernelSimilarity.toStringAsFixed(4)}',
        );
        return const ScanUncertain();
      }

      final classCount = prediction.probabilities.length;
      final uncertaintyThreshold = classCount <= 3 ? 0.35 : 0.25;
      if (prediction.confidence < uncertaintyThreshold) {
        return const ScanUncertain();
      }

      return ScanSuccess(
        fruitLabel: validation?.detectedFruitType ?? 'banana',
        ripenessLabel: prediction.predictedClass,
        fruitConfidence:
            validation?.fruitConfidence ?? gateResult?.bananaProbability ?? 0,
        ripenessConfidence: prediction.confidence,
        classProbabilities: prediction.probabilities,
        greenRatio: pigment.greenRatio,
        brownDarkRatio: pigment.brownDarkRatio,
      );
    } on FormatException catch (e) {
      return ScanFailure(e.message);
    } catch (e) {
      debugPrint('OnDeviceScanService error: $e');
      return ScanFailure(
        _fruitValidator == null
            ? AppStrings.windowsScanProcessingError
            : 'Foto tidak bisa diproses. Pastikan buah terlihat jelas lalu coba lagi.',
      );
    }
  }

  Future<void> dispose() async {
    await _isolateInterpreter?.close();
    _isolateInterpreter = null;
    _interpreter?.close();
    _interpreter = null;
    await _bananaGate?.dispose();
    await _fruitValidator?.dispose();
    _initFuture = null;
  }
}
