import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:fruitlens/core/constants/app_strings.dart';
import 'package:fruitlens/data/models/scan_outcome.dart';
import 'package:fruitlens/services/on_device_banana_gate.dart';
import 'package:fruitlens/services/on_device_scan_service.dart';
import 'package:path/path.dart' as p;
import 'package:tflite_flutter/tflite_flutter.dart';

/// Entry point for a temporary Windows QA executable, built separately from
/// the application that will be distributed.
Future<void> main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!Platform.isWindows || args.length != 4) exit(2);

  final report = <String, Object?>{};
  var code = 0;
  try {
    for (final asset in [
      TfliteImageNetBananaGate.defaultAssetPath,
      OnDeviceScanService.tfliteAssetPath,
    ]) {
      report[p.basename(asset)] = await _invokeBundledModel(asset);
    }
    final samples = await _scanSamples(args.first, args[2], args[3]);
    report['samples'] = samples;
    if (samples.values.every((result) => result is! Map)) {
      throw StateError('No banana sample completed the full pipeline.');
    }
  } catch (error) {
    report['failure'] = error.toString();
    code = 1;
  }
  await File(
    args[1],
  ).writeAsString(const JsonEncoder.withIndent('  ').convert(report));
  exit(code);
}

Future<Map<String, Object?>> _scanSamples(
  String workspace,
  String nonBananaPhoto,
  String knownBananaPhoto,
) async {
  final scanner = OnDeviceScanService(useMlKit: false);
  final scratch = await Directory.systemTemp.createTemp('uji BananaLens é ');
  try {
    final results = <String, Object?>{};
    final samples = [
      'baca/foto_uji/01_hijau_terpal_biru_2252_busuk.jpg',
      'baca/foto_uji/04_kuning_latar_putih_2253_matang.jpg',
      'baca/foto_uji/06_kuning_bintik_latar_putih_2254_busuk.jpg',
      'baca/foto_uji/05_hitam_latar_putih_2254_busuk.png',
      knownBananaPhoto,
      nonBananaPhoto,
    ];
    for (final sample in samples) {
      final name = p.basename(sample);
      final file = await File(
        p.isAbsolute(sample) ? sample : p.join(workspace, sample),
      ).copy(p.join(scratch.path, 'sampel é $name'));
      final outcome = await scanner.scan(file.path);
      if (sample == nonBananaPhoto && outcome is! ScanUncertain) {
        throw StateError('Expected the gate to reject $name.');
      }
      results[name] = switch (outcome) {
        ScanSuccess() => {
          'ripeness': outcome.ripenessLabel,
          'confidence': outcome.ripenessConfidence,
        },
        ScanUncertain() => 'uncertain',
        ScanFailure() => throw StateError('Sample inference failed for $name.'),
      };
    }
    final corrupt = await File(
      p.join(scratch.path, 'rusak.jpg'),
    ).writeAsBytes([1, 2, 3]);
    final outcome = await scanner.scan(corrupt.path);
    if (outcome is! ScanFailure ||
        outcome.message != AppStrings.windowsImageReadError) {
      throw StateError('Corrupt image was not handled as unreadable.');
    }
    results['corrupt'] = 'PASS: unreadable';
    return results;
  } finally {
    await scanner.dispose();
    await scratch.delete(recursive: true);
  }
}

Future<Map<String, Object>> _invokeBundledModel(String asset) async {
  final interpreter = await Interpreter.fromAsset(asset);
  IsolateInterpreter? worker;
  try {
    final inputTensor = interpreter.getInputTensor(0);
    final outputTensor = interpreter.getOutputTensor(0);
    final input = Uint8List(inputTensor.numBytes());
    final output = Uint8List(outputTensor.numBytes());
    final repeatedOutput = Uint8List(output.length);
    worker = await IsolateInterpreter.create(address: interpreter.address);
    await worker.run(input.buffer, output.buffer);
    await worker.run(input.buffer, repeatedOutput.buffer);
    if (output.every((value) => value == 0)) {
      throw StateError('Model returned an empty output: $asset');
    }
    for (var index = 0; index < output.length; index++) {
      if (output[index] != repeatedOutput[index]) {
        throw StateError('Repeated inference changed the output: $asset');
      }
    }
    return {
      'status': 'PASS: allocation, two isolate invocations, disposal',
      'inputShape': inputTensor.shape,
      'inputType': inputTensor.type.name,
      'outputShape': outputTensor.shape,
      'outputType': outputTensor.type.name,
    };
  } finally {
    await worker?.close();
    interpreter.close();
  }
}
