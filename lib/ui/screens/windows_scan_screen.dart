import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fruitlens/core/constants/app_strings.dart';
import 'package:fruitlens/core/theme/app_dimens.dart';
import 'package:fruitlens/providers/camera_providers.dart';
import 'package:fruitlens/providers/scan_notifier.dart';
import 'package:go_router/go_router.dart';

/// Desktop scan entry point. Only the Android screen mounts the camera.
class WindowsScanScreen extends ConsumerStatefulWidget {
  const WindowsScanScreen({super.key});

  @override
  ConsumerState<WindowsScanScreen> createState() => _WindowsScanScreenState();
}

class _WindowsScanScreenState extends ConsumerState<WindowsScanScreen> {
  bool _isPicking = false;
  String? _error;

  Future<void> _pickPhoto() async {
    setState(() {
      _isPicking = true;
      _error = null;
    });
    try {
      final path = await ref.read(photoSourceProvider).pickFromGallery();
      if (!mounted || path == null) return;

      unawaited(ref.read(scanProvider.notifier).scan(path));
      await context.push('/result');
    } on FormatException catch (error) {
      if (mounted) setState(() => _error = error.message);
    } catch (_) {
      if (mounted) setState(() => _error = AppStrings.windowsImageReadError);
    } finally {
      if (mounted) setState(() => _isPicking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final error = _error;
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.windowsPickImage)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimens.screenPadding),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimens.desktopFormWidth,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.folder_open_outlined,
                  size: AppDimens.s48,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: AppDimens.s16),
                Text(
                  AppStrings.windowsScanDescription,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge,
                ),
                if (error != null) ...[
                  const SizedBox(height: AppDimens.s12),
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      error,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ),
                ],
                const SizedBox(height: AppDimens.s20),
                FilledButton.icon(
                  autofocus: true,
                  onPressed: _isPicking ? null : _pickPhoto,
                  icon: const Icon(Icons.image_outlined),
                  label: const Text(AppStrings.windowsPickImage),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
